From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Fri, 06 Nov 2020 07:24:11 +0000
Message-ID: <99685.c722923403@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-722923403
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * The top-level attribute: `gnuradio-with-packages` is gone now. I think it should be an alias pointing to gnuradio3_7.
> > * I tried `gnuradio3_7`: the source plugins `rtlsdr-source`, `osmosdr-source`, `limesdr-sink` are gone now. Shouldn't they be in there?

I've tried to use gnuradio-with-packages but the modules are failing to import.
```
<<< Welcome to GNU Radio Companion 3.7.14.0 >>>

Block paths:
	/nix/store/dkyp8x0pqn540zd1x9smlw5xc2dg525n-gr-nacl-2017-04-10/share/gnuradio/grc/blocks
	/nix/store/bsbknbwv1sj9gikkas10la70jx4b98zy-gr-gsm-2016-08-25/share/gnuradio/grc/blocks
	/nix/store/kq2irc7f03cynzw2qfmhpcd0b4h25vwy-gr-ais-2015-12-20/share/gnuradio/grc/blocks
	/nix/store/f4zyfl769w97gzm0hm60q65d58vz97y5-gr-limesdr-2.0.0/share/gnuradio/grc/blocks
	/nix/store/9rcxfqln5gjb1xgh66xs168s9hljkfac-gr-rds-1.1.0/share/gnuradio/grc/blocks
	/nix/store/gxx5wda58b614yhg0jawzlh3vh75pxy6-gr-osmosdr-0.1.5/share/gnuradio/grc/blocks
	/nix/store/2awmkcws3jhdn28kwva0hmffrgg2928x-gnuradio-3.7.14.0/share/gnuradio/grc/blocks

Generating: '/home/void/gnuradio/top_block.py'

Executing: /nix/store/lhz9zglnxm8s7087clgprf4q3r3k4p9n-python-2.7.18-env/bin/python2.7 -u /home/void/gnuradio/top_block.py

Warning: failed to XInitThreads()
Traceback (most recent call last):
  File "/home/void/gnuradio/top_block.py", line 26, in <module>
    import osmosdr
ImportError: No module named osmosdr

Done
```
