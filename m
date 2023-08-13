From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sun, 13 Aug 2023 02:47:31 +0000
Message-ID: <248105.rc1292620626@nixpkgs.nixlore.dev>
In-Reply-To: <248105.patch.2390eff9dc91@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.patch.2390eff9dc91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292620626
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GStreamer based command line media player";
> +    homepage = "https://space.twc.de/~stefan/gst123.php";
> +    license = licenses.lgpl2Plus;
> +    maintainers = with maintainers; [ swesterfeld ];
> +    inherit (ncurses.meta) platforms;
> +  };

I have noticed in our CI it does not build on Apple/Darwin.
https://github.com/NixOS/nixpkgs/pull/248105/checks?check_run_id=15843117120

So, let's set it as broken on Darwin:

```suggestion
    inherit (ncurses.meta) platforms;
    broken = stdenv.isDarwin;
  };
```
