From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Mon, 14 Mar 2022 12:41:19 +0000
Message-ID: <129707.c1066739882@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-1066739882
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> here is still a missing icon

Wow thanks! It was present for me but yep that's another deprecated one (`gtk-clear` -> `edit-clear`).
(pushed fix)



> Where should i see it? As you see in the screenshot, there is no such option.

Whoa, okay so that first screenshot there's a checkbox near the bottom.

Poking at the code some more I found this:

```C
 	/* Check if the interface language is the same of the selected in the combo,
	 * so that it may be spoken
	 */
	if (lang[i].code[0] == 'C')
		tmp_code = g_strdup ("en");
	else
		tmp_code = g_strdup (lang[i].code);
	if (tmp_code[0] == _("en")[0] && tmp_code[1] == _("en")[1])
		gtk_widget_show (get_wg ("checkbutton_speech"));
	else
		gtk_widget_hide (get_wg ("checkbutton_speech"));
	g_free (tmp_code);
}
```

and elsewhere:

```C
	if (g_str_has_prefix (tmp_code, "en") || g_str_equal (tmp_code, "C"))
		gtk_widget_show (get_wg ("checkbutton_speech"));
	else
		gtk_widget_hide (get_wg ("checkbutton_speech"));
```

Which looks like it is only enabled for `en`(glish) (or `C`).  D'oh.  The earlier bit compares against translated (?) `"en"`, which in translation files looks like it's the language code for each, so maybe there's hope.  Looks like your interface language is not what you're setting -- if those align does it work?

Looks like running with `LANG=es_US.UTF-8 klavaro` works, although had to set language to Spanish (interface language was already spanish), maybe that'll work for you?
