From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janus-gateway: init at 0.11.3
Date: Tue, 29 Jun 2021 22:40:56 +0000
Message-ID: <128627.rc661010628@nixpkgs.nixlore.dev>
In-Reply-To: <128627.patch.19e51737870e@nixpkgs.nixlore.dev>
References: <128627@nixpkgs.nixlore.dev> <128627.patch.19e51737870e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128627#discussion_r661010628
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janus-gateway/default.nix b/pkgs/servers/janus-gateway/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    moveToOutput share/janus "$doc"
> +    moveToOutput etc "$doc"
> +  '';
> +
> +  meta = with lib; {
> +    description = "General purpose WebRTC server";
> +    homepage = "https://janus.conf.meetecho.com/";
> +    license = licenses.gpl3;

`licenses.gpl3` was deprecated in favour of `gpl3Only` and `gpl3Plus` where the first one means that only GPL-v3 applies and the latter one means that any newer version of the GPL can apply (see also Section 14 of GPL-v3).

After taking a brief look at the upstream repository itself, I haven't found any references for this, so `gpl3Only` seems the right choice.
