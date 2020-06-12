From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa recognizes GT-F720 USB scanner only as root
Date: Fri, 12 Jun 2020 16:14:39 +0000
Message-ID: <90184.c643358040@nixpkgs.nixlore.dev>
In-Reply-To: <90184@nixpkgs.nixlore.dev>
References: <90184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90184#issuecomment-643358040
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using bash and AFAIK I didn't configure anything special for it. 

What I find strange is that ``SANE_CONFIG_DIR`` is set:

```
$ echo $SANE_CONFIG_DIR
/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/etc/sane.d
```

I had a look in ``/etc/profile`` and both ``SANE_CONFIG_DIR`` and ``LD_LIBRARY_PATH`` are set from ``/nix/store/1iwzrq3w7g3r9dsddcmzzpki5piyvsfm-set-environment``. So ``LD_LIBRARY_PATH`` seems to be overwritten after sourcing ``/etc/profile``.
