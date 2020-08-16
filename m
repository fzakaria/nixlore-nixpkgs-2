From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 21:18:36 +0000
Message-ID: <94610.c674579281@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674579281
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I think that might be a bug with the `slaptest -f foo -F bar` conversion, which is the recommended upstream way of migrating between config formats.

This works:
```
services.openldap.extraConfig = ''
  include ${pkgs.writeText "home-assistant.schema" ''
    objectClass ( 1.3.6.1.4.1.28297.1.2.4 NAME 'homeAssistant'
            SUP uidObject AUXILIARY
            DESC 'Added to an account to allow home-assistant access'
            MUST (mail) )
    ''}
'';

```

This does not:
```
services.openldap.extraConfig = ''
  objectClass ( 1.3.6.1.4.1.28297.1.2.4 NAME 'homeAssistant'       
          SUP uidObject AUXILIARY                                  
          DESC 'Added to an account to allow home-assistant access'
          MUST (mail) )
'';
```

In their defense, I think this is the first use I've seen of schemas directly in `slapd.conf` :P

Also the command given to print out your config excludes schemas, because the default schemas produce a massive wall of config text that can be done much more easily with `.includes`. I was guessing that most people will only use the default schemas, but it appears not.

I will try and refine it so custom schemas are preserved, or I could just add a note that you'll need to take care of your schemas manually.
