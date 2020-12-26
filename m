From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] kitty: fix CVE-2020-35605
Date: Sat, 26 Dec 2020 21:20:00 +0000
Message-ID: <107662.c751397162@nixpkgs.nixlore.dev>
In-Reply-To: <107662@nixpkgs.nixlore.dev>
References: <107662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107662#issuecomment-751397162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107662` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- kitty

----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty_tests/fonts.py", line 25, in setUp
    self.test_ctx.__enter__()
    self = <kitty_tests.fonts.Rendering testMethod=test_sprite_map>
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty/fonts/render.py", line 389, in __enter__
    set_font_family(opts)
    opts = <kitty.conf.utils.Options object at 0x7feb2e92e010>
    self = <kitty.fonts.render.setup_for_testing object at 0x10d543100>
    send_to_gpu = <function setup_for_testing.__enter__.<locals>.send_to_gpu at 0x10d5803a0>
    sprites = {}
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty/fonts/render.py", line 181, in set_font_family
    font_map = get_font_files(opts)
    debug_font_matching = False
    opts = <kitty.conf.utils.Options object at 0x7feb2e92e010>
    override_font_size = None
    sz = 11.0
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty/fonts/render.py", line 38, in get_font_files
    return get_font_files_coretext(opts)
    opts = <kitty.conf.utils.Options object at 0x7feb2e92e010>
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty/fonts/core_text.py", line 94, in get_font_files
    face = find_best_match(resolve_family(getattr(opts, attr), opts.font_family, bold, italic), bold, italic)
    ans = {}
    attr = 'font_family'
    bold = False
    italic = False
    opts = <kitty.conf.utils.Options object at 0x7feb2e92e010>
  File "/private/tmp/nix-build-kitty-0.18.3.drv-0/source/kitty/fonts/core_text.py", line 79, in find_best_match
    candidates = font_map['family_map'][q]
    bold = False
    candidates = None
    family = 'Menlo'
    font_map = {'family_map': {}, 'ps_map': {}, 'full_map': {}}
    italic = False
    q = 'menlo'
    score = <function find_best_match.<locals>.score at 0x10d6d3700>
    selector = 'full_map'
KeyError: 'menlo'

----------------------------------------------------------------------
Ran 77 tests in 0.679s

FAILED (errors=7, skipped=1)
