From: "schlarpc" <schlarpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Sun, 26 Nov 2023 05:29:47 +0000
Message-ID: <236151.c1826579974@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-1826579974
X-GitHub-Login: schlarpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by this line in aws-cdk, which I believe is attempting to introspect on its package manifest: https://github.com/aws/aws-cdk/blob/b865320674f97bd7dd7cfcc69235d3521e6aa0d4/packages/aws-cdk/lib/init.ts#L163

When running as packaged in nixpkgs, this manifest variable doesn't contain anything in `devDependencies`:

```js
{
  name: 'aws-cdk',
  description: 'CDK Toolkit, the command line tool for CDK apps',
  version: '2.90.0',
  // snip
  devDependencies: {},
}
```

But it is defined in the `package.json` inside the `src` fetched in `node-packages.nix`:

```js
{
  "name": "aws-cdk",
  "description": "CDK Toolkit, the command line tool for CDK apps",
  "version": "2.105.0",
  // snip
  "devDependencies": {
    "constructs": "^10.0.0",
    // snip
  },
}
```

I'm guessing this might be because `aws-cdk` is defined in `node-packages.nix` with `production = true;`, so `devDependencies` get omitted?

```nix
  aws-cdk = nodeEnv.buildNodePackage {
    name = "aws-cdk";
    packageName = "aws-cdk";
    version = "2.105.0";
    # snip
    production = true;
  };
```

Attempting to override this with `nodePackages.aws-cdk.override { production = false; }` gets me an `ENOTCACHED` error which I assume means the dev dependencies aren't captured in the Nix derivation:

```
npm ERR! code ENOTCACHEDidealTree buildDeps
npm ERR! request to https://registry.npmjs.org/@aws-cdk%2fcdk-build-tools failed: cache mode is 'only-if-cached' but no cached response is available
```

That's about all the patience I have for digging into this tonight.
