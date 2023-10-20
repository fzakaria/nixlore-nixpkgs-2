From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Fri, 20 Oct 2023 15:21:38 +0000
Message-ID: <258487.c1772941720@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1772941720
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont want to delay this further and it still looks good to me, but do you use the `-f`?
The target files should not exist and if upstream ever decides to ship them in some way, we silently overwrite them.

Also, since they reside in the same folder, a simple relative link would also work. So something like this should be equivalent:

```nix
ln -s rclone $out/bin/rclonefs
ln -s rclone $out/bin/mount.rclone
```
