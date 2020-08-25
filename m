From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 09:36:21 +0000
Message-ID: <96254.rc476315687@nixpkgs.nixlore.dev>
In-Reply-To: <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev> <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#discussion_r476315687
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -566,15 +492,12 @@ def screenshot(self, filename: str) -> None:
> [...]
> -        ):
> -            self.send_monitor_command("screendump {}".format(tmp))
> -            ret = subprocess.run("pnmtopng {} > {}".format(tmp, filename), shell=True)
> -            os.unlink(tmp)
> -            if ret.returncode != 0:
> -                raise Exception("Cannot convert screenshot")
> +        self.logger.info(f"making screenshot {filename}")
> +        self.send_monitor_command("screendump {}".format(tmp))

i know that you basically just changed the indentation of this code after removing the nesting that we don't support any longer. but can you please at the same time homogenize a bit the formatting to use more `f"screendump {tmp}"` style?
