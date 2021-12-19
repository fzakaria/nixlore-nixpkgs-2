From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql_cant_create_custom_datadir_except_default_value_?= =?utf-8?q?=EF=BC=9F?=
Date: Sun, 19 Dec 2021 14:37:37 +0000
Message-ID: <151093.c997403278@nixpkgs.nixlore.dev>
In-Reply-To: <151093@nixpkgs.nixlore.dev>
References: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093#issuecomment-997403278
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should avoid the `configFile` option unless you have a very specific need for it. This option is considered "advanced" and requires you to understand the `mysql` NixOS module. Using `services.mysql.*` and `services.mysql.settings.*` are a better way to use this module.
> 
> > It works,but why?
> 
> Some of the values you specified in your configuration file conflicted with what the NixOS `mysql` module expected.
> 
> Specifically:
> 
> * you were trying to set the user `mysql` runs as in your `services.mysql.configFile` file which conflicted with the NixOS modules `services.mysql.user` definition -> use `services.mysql.user` instead
> * you were trying to set the data directory `mysql` uses in your `services.mysql.configFile` file which conducted with the NixOS module -> use `services.mysql.dataDir` instead
> 
> I noticed that the `mysql` module makes **many** assumptions that are not documented for the user. I'm hoping to create a series of PRs to improve the situation with this module so the documentation is more clear and there are fewer hard coded assumptions.
> 
> If you have any additional questions before we close this issue please don't hesitate to ask. Additionally, if you have any suggestions on documentation improvements based on your experience I would appreciate the feedback.
> 
> Thanks.

Well,I need learn more about  mysql and nixos mysql module on my own，thank you
