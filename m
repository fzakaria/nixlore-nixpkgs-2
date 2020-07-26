From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Sun, 26 Jul 2020 22:22:26 +0000
Message-ID: <93777.rc460580639@nixpkgs.nixlore.dev>
In-Reply-To: <93777.patch.5b2b1bd5f7d8@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.patch.5b2b1bd5f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460580639
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1fghbl0b418ld5szjafbiz3vp773skc0l6kaif5c2vsh2ivgr6hl";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/devture/matrix-corporal";
> +    description = "Reconciliator and gateway for a managed Matrix server";
> +    maintainers = [ teams.matrix.members ];

* `teams.matrix.members` is already a list, so this should be assigned directly to `maintainers`.
* I'm actually against setting the full team here. Back when I introduced it, I asked a few people about the responsibilities and some were skeptical about maintaining small community-pkgs (like `mautrix-whatsapp` or, well, this one).
