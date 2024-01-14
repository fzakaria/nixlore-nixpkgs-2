From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Sun, 14 Jan 2024 20:11:44 +0000
Message-ID: <229235.c1891060190@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1891060190
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experienced some weirdness with the cage service. In my case, I kept getting unexpected "permission denied" errors. At first I thought it due to the udev rules, but it turns out the issue was because cage starts the "caged" program in the root directory (`/`).

This becomes an issue if the "caged" program (or any of it's descendants) attempt to create a file in the `cwd`, where they will be denied since the root system directory (`/`) is owned by root. In my case, I was using gphoto2 which [tries](https://github.com/gphoto/gphoto2/blob/d831dcbe5c73ad9c5956ae8e22d2ea65eedee485/gphoto2/main.c?plain=1#L627-L633) (and fails) to create a temp file in the `cwd`, not expecting it to be `/`.

To fix it, I did the following:

```diff
- services.cage.program = "${pkgs.xterm}/bin/xterm";
+ services.cage.program = pkgs.writeShellScript "cage-program" ''
+   cd /home/${user}
+   exec ${pkgs.xterm}/bin/xterm
+ '';
```

I doubt this is the root cause of your original issue, but thought I'd share my experience in case you also were caught off guard by the behavior.
