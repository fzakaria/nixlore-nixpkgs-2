From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: add patch to fix -stack_size flag issue on darwin
Date: Thu, 31 Mar 2022 20:59:38 +0000
Message-ID: <166661.c1085109462@nixpkgs.nixlore.dev>
In-Reply-To: <166661@nixpkgs.nixlore.dev>
References: <166661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166661#issuecomment-1085109462
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, @ofborg didn't have any issues.

This is what was giving me trouble (with sandboxing enabled):
```
test_box_drawing (kitty_tests.fonts.Rendering) ... 2022-03-31 20:54:51.832 python3.9[13034:80023782] XType: com.apple.fonts is not accessible.
2022-03-31 20:54:51.832 python3.9[13034:80023782] XType: XTFontStaticRegistry is enabled.
2022-03-31 20:54:51.852 python3.9[13034:80023782] CoreText: System LastResort not available, using built-in copy.
ok
test_coalesce_symbol_maps (kitty_tests.fonts.Rendering) ... ok
test_emoji_presentation (kitty_tests.fonts.Rendering) ... ok
test_fallback_font_not_last_resort (kitty_tests.fonts.Rendering) ... FAIL
test_font_rendering (kitty_tests.fonts.Rendering) ... python3.9(13034,0x1009f8580) malloc: *** error for object 0x70000001037473a0: pointer being freed was not allocated
python3.9(13034,0x1009f8580) malloc: *** set a breakpoint in malloc_error_break to debug
```

(Without sandboxing I was getting an error caused by something related to my Fish shell config.)

I'm going to push an update with a short comment with some context about the patch. I'd be happy to merge after that.
