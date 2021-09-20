From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Mon, 20 Sep 2021 10:10:11 +0000
Message-ID: <134921.c922790582@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-922790582
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetch didn't fail because of sandboxing, it failed because the remote couldn't find the commit. I'm not sure why exactly nix was attempting to fetch commit `30aa0baa` on the `psst` branch of the druid repo, but it [appears](https://github.com/jpochyla/druid/commit/30aa0baa) to no longer be part of the branch, supposedly after a force-push. Whatever may have occured exactly, the build should now succeed. However, the application fails for me on wayland with a blank small square window and:

```
(psst-gui:141599): Gtk-CRITICAL **: 12:05:18.310: gtk_window_set_default_size: assertion 'width >= -1' failed
```
