From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 06:53:25 +0000
Message-ID: <222939.rc1148490785@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148490785
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs = [
> +    nodejs
> +    makeWrapper
> +    pkgs.yarn
> +    pkgs.matrix-sdk-crypto-nodejs
> +  ];
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/yarn.lock";

~you can't do this since the yarnLock file needs to be read in order to evaluate this derivation. Nix can read files from derivations ("import-from-derivation"), but using this feature is not allowed in nixpkgs. So you need to copy the lockfile.~

~You might want to add a line to the update-script that also fetches the new yarn.lock from github (`curl https://raw.githubusercontent.com/Gnuxie/Draupnir/v$latestVersion/yarn.lock > yarn.lock`)~

Sorry, this is fine (it's just a fixed output derivation). The import-from-derivation is happening in the packageJSON import 5 lines below :)
