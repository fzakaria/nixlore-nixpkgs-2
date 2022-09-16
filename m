From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner fails with "Could not find a part of the path '/proc/1/cgroup'"
Date: Fri, 16 Sep 2022 14:43:33 +0000
Message-ID: <191358.c1249458342@nixpkgs.nixlore.dev>
In-Reply-To: <191358@nixpkgs.nixlore.dev>
References: <191358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191358#issuecomment-1249458342
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this will help?

```nix
{
   systemd.services.github-runner.serviceConfig = {
       ProtectControlGroups = false;
       RestrictNamespaces = false;
   };
}
```

If that works we should probably add that under a `enableDocker` option along with adding the service to the `"docker"` group.
