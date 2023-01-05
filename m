From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 03:53:19 +0000
Message-ID: <208983.rc1062088894@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061985883@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061985883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062088894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
> @@ -251,24 +251,19 @@ in
>     <para>
>      The list of available packages in the various ELPA repositories can be seen
>      with the following commands:
> -    <example xml:id="module-services-emacs-querying-packages">

I guess we could do something like the following for now and add anchor markers later:
```lua
local function escape_attr(s)
  s = gsub(s, "&", "&amp;")
  s = gsub(s, "<", "&lt;")
  s = gsub(s, '"', "&quot;")
  return s
end

local function escape(s)
  s = gsub(s, "&", "&amp;")
  s = gsub(s, "<", "&lt;")
  return s
end

function CodeBlock(code)
  -- Return modified latex code as a raw block
  local attrs = ''
  if code.identifier ~= nil then
    attrs = attrs .. ' xml:id="' .. escape_attr(code.identifier) .. '"'
  end
  if #code.classes ~= 0 then
    attrs = attrs .. ' language="' .. escape_attr(code.classes[0]) .. '"'
  end
  for a, v in code.attributes do
    attrs = attrs .. ' ' .. escape_attr(a) .. '="' .. escape_attr(v) .. '"'
  end

  local block = '<programlisting' .. attrs .. '>\n' .. escape(code.text) .. '\n</programlisting>'
  return pandoc.RawBlock('docbook', block)
end
```
