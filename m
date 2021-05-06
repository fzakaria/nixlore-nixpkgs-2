From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 09:38:32 +0000
Message-ID: <121896.rc627263380@nixpkgs.nixlore.dev>
In-Reply-To: <121896@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627263380
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/test-utilities.nix b/pkgs/build-support/test-utilities.nix
> @@ -0,0 +1,8 @@
> +{ runCommand }:
> +
> +{
> +    testVersion = command: args: version: runCommand "test-version" { meta.timeout = 60; } ''

What about something like

```
{ package ? throw "testVersion: specify at least { package } or { command, version }",
  command ? "${packages}/bin/${package.pname or package.name}",
  args ? "--version",
  version ? package.version,
}:
```
