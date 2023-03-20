From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 20 Mar 2023 19:11:52 +0000
Message-ID: <221862.c1476796262@nixpkgs.nixlore.dev>
In-Reply-To: <221862@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#issuecomment-1476796262
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an aarch64 device, but sadly without any graphical output. As it is, the package builds on aarch64, but I have no way of testing if it runs like intended. Here is the output when running on an headless machine:

```
root@anunnaki:~/nixpkgs# ./result/opt/Pulsar/pulsar --no-sandbox
Fontconfig error: Cannot load default config file: No such file: (null)
Segmentation fault (core dumped)
```

This fontconfig doesn't surprise me, but I can't really test if this segfault is caused by a lack of fontconfig, or by something else.

No behaviour change on x86_64.
