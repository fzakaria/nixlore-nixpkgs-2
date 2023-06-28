From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: remove default attachment-cache-dir
Date: Wed, 28 Jun 2023 01:04:25 +0000
Message-ID: <240160.c1610427127@nixpkgs.nixlore.dev>
In-Reply-To: <240160@nixpkgs.nixlore.dev>
References: <240160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240160#issuecomment-1610427127
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let me know if I understand correctly.
The module doesn't generate an error when base-url is not set, so a user making an upgrade without base-url will get a cryptic error.
The use case for not setting base-url is to use ntfy only on localhost and not open it to the internet.
Did I understand correctly ?

I'm fine with removing the default personally, but we should have something like 
```
      ] ++ lib.optional (cfg.settings.attachment-cache-dir != null && (lib.hasPrefix "/var/lib/ntfy-sh" cfg.settings.attachment-cache-dir)) "d ${cfg.settings.attachment-cache-dir} 0700 ${cfg.user} ${cfg.group} - -";
```
in the tmp file rules to ensure that the folder is created in case someone sets the value.

also most likely we should set a default in case someone sets a base-url. how about something like
```
        attachment-cache-dir = mkIf (cfg.settings.base-url != null) (mkDefault "/var/lib/ntfy-sh/attachments");
```

tagging @JulienMalka and @Tom-Hubrecht who have been active on this module as they might be impacted (and in case they are interested).
