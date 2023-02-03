From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.2.4 -> 3.2.5
Date: Fri, 03 Feb 2023 12:49:34 +0000
Message-ID: <214167.c1415828405@nixpkgs.nixlore.dev>
In-Reply-To: <214167@nixpkgs.nixlore.dev>
References: <214167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214167#issuecomment-1415828405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular patch seems easy to indent, so I could do that:
```nix
{
  postPatch = ''
    patch meson.build <<-EOF
      @@ -50,2 +50,2 @@
      -systemd_work_dir = prefix / get_option('localstatedir') / 'lib' / 'knot-resolver'
      -systemd_cache_dir = prefix / get_option('localstatedir') / 'cache' / 'knot-resolver'
      +systemd_work_dir  = '/var/lib/knot-resolver'
      +systemd_cache_dir = '/var/cache/knot-resolver'
    EOF

    # ExecStart can't be overwritten in overrides.
    # We need that to use wrapped executable and correct config file.
    ...
  '';
```
