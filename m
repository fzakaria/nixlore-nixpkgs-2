From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 02:21:19 +0000
Message-ID: <207631.rc1064247330@nixpkgs.nixlore.dev>
In-Reply-To: <207631.rc1063084143@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.rc1063084143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1064247330
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -7,21 +7,37 @@
> [...]
> +      hash = "sha256-NORv1XAmM39hXOz4AxbByzydZ5Zn3NbiWJeZHmLb0hI=";
> +      revert = true;
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/borgbackup/borg/commit/cc0ad321dc32b78ce2f2f625ae91040fddf3fd8c.patch";
> +      hash = "sha256-kM9TfjMJkmGr3XZGB85HpcwuBJV8Y/vHEGnlDMUhKso=";
> +      revert = true;
> +    })

Still doesn't really explain why it passes for me and fails for you, though. You got size 0, implying nothing got written at all.

```py
import io
print (io.DEFAULT_BUFFER_SIZE)
```

shows the buffer size (for me) is 8192. Which is considerably smaller than the ChunkIndex() == 90350 your assert shows, so it should have flushed just by virtue of the buffer being full. Time shouldn't really enter into it - os level write queues have a race aspect, but it seems unlikely that cpython has a background thread for any of this; cpython isn't very multi-threaded.

And this is nix, where things are supposed to be pretty hermetic, so we shouldn't just be on different versions/configurations of python or anything (unless you have overlays...).

So I guess that leaves the possibility that cpython is doing more than just using that default...
