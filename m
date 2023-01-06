From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Fri, 06 Jan 2023 19:33:15 +0000
Message-ID: <208299.c1374040352@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1374040352
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the old interface still works as expected, also with deprecation warnings
```
services.dokuwiki.sites."localhost" = {
  aclUse = false;
  templates = [ dokuwiki-template-mindthedark ];
  extraConfig = ''
    $conf['title'] = 'Project-Insanity';
    $conf['userewrite'] = 1;
    $conf['template'] = 'mindthedark';
    $conf['tpl']['mindthedark']['autoDark'] = true;
  '';
};
```
Using the new `settings` works too
```
services.dokuwiki.sites."localhost" = {
  templates = [ dokuwiki-template-mindthedark ];
  settings = {
    acluse = false;
    title = "Project-Insanity";
    userewrite = true;
    template = "mindthedark";
    #tpl.mindthedark.autoDark = true;
  };
};
```
Only the nested configuration line `tpl.mindthedark.autoDark` fails. Not sure how to configure parameters like this with the new `settings` option.

Will the `extraConfig` option be dropped in the future or is it still required?
