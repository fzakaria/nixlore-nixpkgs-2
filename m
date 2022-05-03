From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Tue, 03 May 2022 17:31:43 +0000
Message-ID: <170641.c1116363153@nixpkgs.nixlore.dev>
In-Reply-To: <170641@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#issuecomment-1116363153
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would've written the `themeInstallSteps` a bit differently, using `srcs` and `fetchzip` to get automatic unpacking and such.

Indeed, the `srcs` and `fetchzip` look better-suited for this task. However, the files in the zip do not have their permissions set (*at all*), and `fetchzip` fails with a list of `mv: cannot open '/build/unpack/name.of.the.file.json' for reading: Permission denied` errors. I will see if I manage a workaround.
