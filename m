From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Wed, 08 Feb 2023 02:17:49 +0000
Message-ID: <212740.c1421881983@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1421881983
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, please consider reporting this to linuxmint. I checked nautilus and they [removed these code](https://github.com/GNOME/nautilus/commit/e6e72e35c9cc2a343cfd6ede81f3d8d4049099f6) after [their search rewrite/redesign](https://bugzilla.gnome.org/show_bug.cgi?id=679900) so we are on our own.

I actually wonder whether a `GTK_IS_WIDGET` check is needed

```diff
-		gtk_widget_destroy (container->details->search_window);
+		if (GTK_IS_WIDGET (container->details->search_window))
+			gtk_widget_destroy (container->details->search_window);
```

But it is unclear to me why the null check is not enough :upside_down_face:
