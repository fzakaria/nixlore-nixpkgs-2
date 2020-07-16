From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 18:43:17 +0000
Message-ID: <93273.c659598674@nixpkgs.nixlore.dev>
In-Reply-To: <93273@nixpkgs.nixlore.dev>
References: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273#issuecomment-659598674
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, try something like this:
```
   postFixup = ''
     wrapProgram $out/bin/qutebrowser \
      "''${gappsWrapperArgs[@]}" \
      "''${qtWrapperArgs[@]}" \
      ${optionalString (! withWebEngineDefault) "--add-flags '--backend webkit'"}
   '';
```
