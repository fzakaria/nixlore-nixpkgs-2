From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Thu, 23 Mar 2023 00:30:42 +0000
Message-ID: <222374.c1480423362@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1480423362
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually making a i-don't-know-what-this-might-break-but-this-fixes-the-original-problem fix *looks* easy :clown_face: 

```bash
substituteInPlace clutter/clutter/clutter-actor.c --replace \
  "actions = _clutter_meta_group_peek_metas (priv->actions);" \
  "actions = g_list_copy ((GList *)_clutter_meta_group_peek_metas (priv->actions));"
```
