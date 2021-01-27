From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Wed, 27 Jan 2021 12:27:58 +0000
Message-ID: <110632.rc565268567@nixpkgs.nixlore.dev>
In-Reply-To: <110632.rc565051704@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.rc565051704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r565268567
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -17,26 +17,29 @@ in
>              "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz"
>              "https://web.archive.org/web/https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz"

Actually, I don't think the `archive.org` URL helps us anyway, since the `nomachine.com` doesn't issue a 404, but sends back a page, which gives a hash mismatch. Nix never tries the second URL, so we can get rid of it.
