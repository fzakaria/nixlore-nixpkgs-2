From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Mon, 01 Mar 2021 22:07:29 +0000
Message-ID: <114567.c788334344@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-788334344
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mousepad` is not working for me:
> 
> ```
> $ result/bin/mousepad 
> 
> (process:25308): GLib-GIO-CRITICAL **: 13:48:25.458: g_settings_schema_list_keys: assertion 'schema != NULL' failed
> 
> (process:25308): GLib-GIO-CRITICAL **: 13:48:25.458: g_settings_schema_list_children: assertion 'schema != NULL' failed
> Segmentation fault (core dumped)
> ```

The segmentation fault was due to not finding the mousepad gsettings schemas.

I have found a fix for it: we have to allow checking parent sources when looking up the mousepad schema when the function `g_settings_schema_source_lookup` is called.
