From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hasura-cli: `hasura metadata apply` fails due to plugin issues
Date: Thu, 03 Nov 2022 19:29:47 +0000
Message-ID: <113756.c1302573809@nixpkgs.nixlore.dev>
In-Reply-To: <113756@nixpkgs.nixlore.dev>
References: <113756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113756#issuecomment-1302573809
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar problem with the `metadata export` command:

```
$ hasura metadata export
WARN Unable to find an embedded cli-ext. So trying to fetch it from CDN
WARN Tip: --cli-ext-path can be used for setting up cli-ext from local file system
FATA[0004] failed to export metadata: cannot export actions from metadata: error parsing metadata
object: actions
file: actions.yaml
error: error in converting metadata to sdl: fork/exec /home/g/.hasura/cli-ext/dev/cli-ext-2288152964/cli-ext: no such file or directory:
```

I've tried installing the plugin directly to no avail:

```
# This didn't fix it:
$ hasura plugins install cli-ext
```
