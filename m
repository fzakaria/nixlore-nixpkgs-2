From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Tue, 12 Sep 2023 21:44:45 +0000
Message-ID: <119132.c1716498185@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1716498185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI building the docs with mobilizon enabled yields those warnings:

```
[root@hydra:~]# nix-store --read-log /nix/store/1nnp0p3n7vdxa8hjnqz58nqgj12jlbg0-options.json.drv | cat
warning: option services.mobilizon.enable description uses DocBook
warning: option services.mobilizon.nginx.enable description uses DocBook
warning: option services.mobilizon.settings description uses DocBook
warning: option services.mobilizon.settings.":mobilizon".":instance".email_from description uses DocBook
warning: option services.mobilizon.settings.":mobilizon".":instance".email_reply_to description uses DocBook
warning: option services.mobilizon.settings.":mobilizon".":instance".hostname description uses DocBook
warning: option services.mobilizon.settings.":mobilizon".":instance".name description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Storage.Repo".database description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Storage.Repo".socket_dir description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Storage.Repo".username description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Web.Endpoint".has_reverse_proxy description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Web.Endpoint".http.ip description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Web.Endpoint".http.port description uses DocBook
warning: option services.mobilizon.settings.":mobilizon"."Mobilizon.Web.Endpoint".url.host description uses DocBook
Explanation: The documentation contains descriptions, examples, or defaults written in DocBook. NixOS is in the process of migrating from DocBook to Markdown, and DocBook is deprecated for option documentation. To change your module to use Markdown, apply mdDoc and literalMD and use the *MD variants of option creation functions where they are available. For example:

  example.foo = mkOption {
    description = lib.mdDoc ''your description'';
    defaultText = lib.literalMD ''your description of default'';
  };

  example.enable = mkEnableOption (lib.mdDoc ''your thing'');
  example.package = mkPackageOptionMD pkgs "your-package" {};
  imports = [ (mkAliasOptionModuleMD [ "example" "args" ] [ "example" "settings" ]) ];
```
