From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Mon, 09 Jan 2023 00:08:18 +0000
Message-ID: <209632.rc1064225107@nixpkgs.nixlore.dev>
In-Reply-To: <209632.patch.2706f704fded@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.patch.2706f704fded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1064225107
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sharing/default.nix b/pkgs/servers/sharing/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # The prepack script runs the build script, which we'd rather do in the build phase.
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +  meta = with lib; {
> +    description = "Sharing is a command-line tool to share directories and files from the CLI to iOS and Android devices without the need of an extra client app.";

Per [contributing.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), the description should not start with a package name and should not end in a period.

```suggestion
    description = "Command-line tool to share directories and files to mobile devices";
```
