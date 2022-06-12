From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sun, 12 Jun 2022 10:31:22 +0000
Message-ID: <176146.rc895150338@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r895150338
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/docbook-writer/rst-roles.lua b/doc/build-aux/pandoc-filters/docbook-writer/rst-roles.lua
> @@ -32,5 +32,9 @@ function Code(elem)
>      if tag ~= nil then
>        return pandoc.RawInline('docbook', '<' .. tag .. '>' .. content .. '</' .. tag .. '>')
>      end
> +  elseif elem.attributes['role'] == 'command' then
> +    return pandoc.RawInline('docbook', '<command>' .. content .. '</command>')
> +  elseif elem.attributes['role'] == 'option' then
> +    return pandoc.RawInline('docbook', '<option>' .. content .. '</option>')

these should move upward, next to the block that handles `{file}`
