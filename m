From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 09:26:32 +0000
Message-ID: <91084.rc442731677@nixpkgs.nixlore.dev>
In-Reply-To: <91084.rc442713209@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev> <91084.rc442713209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#discussion_r442731677
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -0,0 +1,250 @@
> [...]
> +
> +    ti = tarfile.TarInfo(path)
> +    ti.size = len(content)
> +    ti.mtime = mtime
> +    tar.addfile(ti, io.BytesIO(content))
> +
> +
> +# Main

Definitely, yes. We'll change that too, thanks!
