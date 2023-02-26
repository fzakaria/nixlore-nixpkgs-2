From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Sun, 26 Feb 2023 02:37:43 +0000
Message-ID: <217402.rc1118008548@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1116862948@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1116862948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1118008548
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    pycairo
> +    requests
> +    pygobject3
> +  ];
> +
> +  postPatch = ''
> +    cat >setup.py <<'EOF'

Alright. I agree that using `substituteAll` is ugly but I feel like having two update two files for a version bump would be worse, and it doesn't cause any issues with syntax highlighting. I've added the changes.

I tried and the errors from the Python interpreter seem to be the same, both with and without `substituteAll`. I'm not sure why it'd make a difference?
