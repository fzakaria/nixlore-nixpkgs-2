From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:48:39 +0000
Message-ID: <185258.c1236377835@nixpkgs.nixlore.dev>
In-Reply-To: <185258@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#issuecomment-1236377835
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this PR can be closed as we merged another Dolibarr PR.

Le dim. 4 sept. 2022 à 18:47, Sandro ***@***.***> a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/tests/dolibarr.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339565>:
>
> > +    machine.wait_for_unit("multi-user.target")
>
> +    machine.wait_for_unit("nginx.service")
>
> +    machine.wait_for_unit("mysql.service")
>
>
> ⬇️ Suggested change
>
> -    machine.wait_for_unit("multi-user.target")
>
> -    machine.wait_for_unit("nginx.service")
>
> -    machine.wait_for_unit("mysql.service")
>
>
> This shouldn't be necessary if dolibarr sets its systemd options correct
> and we miss a testing potential here.
> ------------------------------
>
> In nixos/tests/dolibarr.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339635>:
>
> > +    machine.succeed("echo passwordfile is='${passwordFile}' >&2")
>
> +    machine.succeed("cat ${passwordFile} >&2")
>
> +    machine.succeed("cat ${mysqlCreds} >&2")
>
> +    machine.succeed(
>
> +      "echo 'SELECT User,Host,Password FROM mysql.user;' | mysql -u root >&2"
>
> +    )
>
> +    machine.succeed(
>
> +      "echo 'SHOW DATABASES;' | mysql --defaults-extra-file=${mysqlCreds} -u dolibarr -N >&2"
>
> +    )
>
> +    machine.succeed("cat /etc/dolibarr/conf.php >&2")
>
>
> This looks like debugging leftover to me.
> ------------------------------
>
> In nixos/tests/dolibarr.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339667>:
>
> > +    machine.succeed("${pkgs.mariadb}/bin/mysqldump -u root dolibarr > /tmp/dolibarr-db.sql")
>
> +    machine.copy_from_vm("/tmp/dolibarr-db.sql")
>
>
> Why do we dump this sql file? What do we do with it?
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340074>:
>
> > +        echo ${escapeShellArg initConfig}  > /etc/${app}/conf.php && \
>
> +        ${pkgs.replace-secret}/bin/replace-secret '${passwordPlaceholder}' '${cfg.initialDbPasswordFile}' /etc/${app}/conf.php && \
>
> +        ${pkgs.replace-secret}/bin/replace-secret '${uniqueIdPlaceholder}' $tmp_hash /etc/${app}/conf.php && \
>
> +        chown ${app}:${app} /etc/${app}/conf.php && \
>
> +        chmod 0600 /etc/${app}/conf.php
>
> +      rm -f $tmp_hash
>
> +    '';
>
> +
>
> +    users.users.${app} = {
>
> +      isSystemUser = true;
>
> +      createHome = true;
>
> +      home = "/etc/${app}";
>
> +      group = app;
>
> +    };
>
> +    users.groups.${app} = { };
>
> +    networking.firewall.allowedTCPPorts = [ 80 ];
>
>
> This should be an option.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340084>:
>
> > +        ${pkgs.replace-secret}/bin/replace-secret '${passwordPlaceholder}' '${cfg.initialDbPasswordFile}' /etc/${app}/conf.php && \
>
> +        ${pkgs.replace-secret}/bin/replace-secret '${uniqueIdPlaceholder}' $tmp_hash /etc/${app}/conf.php && \
>
> +        chown ${app}:${app} /etc/${app}/conf.php && \
>
> +        chmod 0600 /etc/${app}/conf.php
>
> +      rm -f $tmp_hash
>
> +    '';
>
> +
>
> +    users.users.${app} = {
>
> +      isSystemUser = true;
>
> +      createHome = true;
>
> +      home = "/etc/${app}";
>
> +      group = app;
>
> +    };
>
> +    users.groups.${app} = { };
>
> +    networking.firewall.allowedTCPPorts = [ 80 ];
>
> +    environment.systemPackages = [ myphp ];
>
>
> Is this some management tool?
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340092>:
>
> > +      # Setup config file
>
> +      tmp_hash=$(mktemp)
>
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
>
> +      [ ! -f /etc/${app}/conf.php ] && \
>
> +        echo ${escapeShellArg initConfig}  > /etc/${app}/conf.php && \
>
> +        ${pkgs.replace-secret}/bin/replace-secret '${passwordPlaceholder}' '${cfg.initialDbPasswordFile}' /etc/${app}/conf.php && \
>
> +        ${pkgs.replace-secret}/bin/replace-secret '${uniqueIdPlaceholder}' $tmp_hash /etc/${app}/conf.php && \
>
> +        chown ${app}:${app} /etc/${app}/conf.php && \
>
> +        chmod 0600 /etc/${app}/conf.php
>
> +      rm -f $tmp_hash
>
> +    '';
>
> +
>
> +    users.users.${app} = {
>
> +      isSystemUser = true;
>
> +      createHome = true;
>
> +      home = "/etc/${app}";
>
>
> That is a weird home.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340182>:
>
> > +      chown -R ${app}:${app} /var/lib/${app}
>
> +      chmod -R 0700 /var/lib/${app}
>
>
> This can also easily be handled by tmpfiles.d
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340353>:
>
> > +        $dolibarr_nocsrfcheck='0';
>
> +        $dolibarr_main_instance_unique_id='${uniqueIdPlaceholder}';
>
> +        $dolibarr_mailing_limit_sendbyweb='0';
>
> +        $dolibarr_main_distrib='standard';
>
> +      '';
>
> +    in stringAfter [ "etc" "groups" "users" ] ''
>
> +      # Setup folders in /var/lib/${app}/documents
>
> +      mkdir -p /var/lib/${app}/documents/{mycompany,medias,users,facture,propale,ficheinter,produit,doctemplates}
>
> +      chown -R ${app}:${app} /var/lib/${app}
>
> +      chmod -R 0700 /var/lib/${app}
>
> +
>
> +      # Setup config file
>
> +      tmp_hash=$(mktemp)
>
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
>
> +      [ ! -f /etc/${app}/conf.php ] && \
>
> +        echo ${escapeShellArg initConfig}  > /etc/${app}/conf.php && \
>
>
> Why are we not copying this file?
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340416>:
>
> > +      tmp_hash=$(mktemp)
>
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
>
>
> Do we need to handle this id securely? Does it need to be an md5 hash?
> Otherwise we could simplify this be using uuidgen.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340521>:
>
> > +        $dolibarr_main_restrict_os_commands='mysqldump, mysql, pg_dump, pgrestore';
>
> +        $dolibarr_nocsrfcheck='0';
>
> +        $dolibarr_main_instance_unique_id='${uniqueIdPlaceholder}';
>
> +        $dolibarr_mailing_limit_sendbyweb='0';
>
> +        $dolibarr_main_distrib='standard';
>
> +      '';
>
> +    in stringAfter [ "etc" "groups" "users" ] ''
>
> +      # Setup folders in /var/lib/${app}/documents
>
> +      mkdir -p /var/lib/${app}/documents/{mycompany,medias,users,facture,propale,ficheinter,produit,doctemplates}
>
> +      chown -R ${app}:${app} /var/lib/${app}
>
> +      chmod -R 0700 /var/lib/${app}
>
> +
>
> +      # Setup config file
>
> +      tmp_hash=$(mktemp)
>
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
>
> +      [ ! -f /etc/${app}/conf.php ] && \
>
>
> This would be simpler done in an if ; then; done
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340689>:
>
> > +        $dolibarr_main_db_host='localhost';
>
> +        $dolibarr_main_db_port='3306';
>
> +        $dolibarr_main_db_name='${app}';
>
> +        $dolibarr_main_db_prefix='llx_';
>
>
> The host, port and prefix should be configurable.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340780>:
>
> > +        $dolibarr_main_prod='0';
>
> +        $dolibarr_main_force_https='0';
>
> +        $dolibarr_main_restrict_os_commands='mysqldump, mysql, pg_dump, pgrestore';
>
> +        $dolibarr_nocsrfcheck='0';
>
>
> Why are those security features off?
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340874>:
>
> > +    };
>
> +
>
> +    systemd.services.dolibarr-mysql-db-init = {
>
> +      description = "Initialize mysql db for ${app}";
>
> +      wants = [ "mysql.service" ];
>
> +      after = [ "mysql.service" ];
>
> +      serviceConfig = let
>
> +        script =  let
>
> +          mysqlPasswordActivation = let
>
> +              initialScript = ''
>
> +                CREATE USER IF NOT EXISTS '${app}'@'localhost' IDENTIFIED BY '${passwordPlaceholder}';
>
> +                GRANT ALL PRIVILEGES ON ${app}.* TO '${app}'@'localhost';
>
> +              '';
>
> +            in (if (cfg.initialDbPasswordFile != null) then ''
>
> +              tmp_script_file=$(mktemp)
>
> +              echo ${escapeShellArg initialScript} > $tmp_script_file
>
>
> This should be copied.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340960>:
>
> > +            include                  ${pkgs.nginx}/conf/fastcgi_params;
>
> +            include                  ${pkgs.nginx}/conf/fastcgi.conf;
>
>
> ⬇️ Suggested change
>
> -            include                  ${pkgs.nginx}/conf/fastcgi_params;
>
> -            include                  ${pkgs.nginx}/conf/fastcgi.conf;
>
> +            include                  ${config.services.nginx.package}/conf/fastcgi_params;
>
> +            include                  ${config.services.nginx.package}/conf/fastcgi.conf;
>
>
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341045>:
>
> > +      virtualHosts."${app}.com" = {
>
> +        listen = [{
>
> +          addr = "0.0.0.0";
>
> +          port = 80;
>
> +        }];
>
> +        root = "${webroot}";
>
> +        locations."/" = {
>
> +          tryFiles = "$uri $uri/ $uri.php";
>
> +          index = "index.php";
>
> +        };
>
> +        locations."~ \\.php$" = {
>
> +          tryFiles = "$uri =404";
>
> +          fastcgiParams = {
>
> +            SCRIPT_FILENAME = "$document_root$fastcgi_script_name";
>
> +            SERVER_NAME = "$http_host";
>
> +            PHP_VALUE = "upload_max_filesize=5M \\n post_max_size=5M";
>
>
> This should be configurable
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341055>:
>
> > +        "php_admin_value[error_log]" = "stderr";
>
> +        "php_admin_flag[log_errors]" = true;
>
> +        "catch_workers_output" = true;
>
> +      };
>
> +      phpEnv = {
>
> +        "PATH" = lib.makeBinPath [ myphp ];
>
> +      };
>
> +    };
>
> +    services.nginx = {
>
> +      enable = true;
>
> +      virtualHosts."${app}.com" = {
>
> +        listen = [{
>
> +          addr = "0.0.0.0";
>
> +          port = 80;
>
> +        }];
>
> +        root = "${webroot}";
>
>
> ⬇️ Suggested change
>
> -        root = "${webroot}";
>
> +        root = webroot;
>
>
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341514>:
>
> > +      description = ''
>
> +        Whether to preinstall dolibarr or not.
>
> +
>
> +        <note><para>
>
> +          The database is automatically configured with the following credentials:
>
> +
>
> +
>
> +          <itemizedlist>
>
> +            <listitem><para>login is <literal>dolibarrlogin</literal></para></listitem>
>
> +            <listitem><para>password is <literal>123dolibarrlogin_pass</literal></para></listitem>
>
> +          </itemizedlist>
>
> +        </para></note>
>
> +      '';
>
>
> This should use mkDoc
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341531>:
>
> > +        htdocs/install/inc.php
>
> +    '';
>
> +    dontBuild = true;
>
> +    installPhase = ''
>
> +      mkdir -p "$out"
>
> +      cp -r * $out
>
> +    '';
>
> +  };
>
> +  webroot = "${dolibarr}/htdocs";
>
> +  passwordPlaceholder = "__PLACEHOLDER_PASSWORD__";
>
> +  uniqueIdPlaceholder = "__PLACEHOLDER_UNIQUE_ID__";
>
> +in
>
> +with lib; {
>
> +  options.services.dolibarr = {
>
> +    enable = mkEnableOption "Dolibarr ERP &amp; CRM";
>
> +    preInstalled = mkEnableOption "Preinstall dolibarr"// {
>
>
> ⬇️ Suggested change
>
> -    preInstalled = mkEnableOption "Preinstall dolibarr"// {
>
> +    preInstalled = mkEnableOption "Preinstall dolibarr" // {
>
>
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341557>:
>
> > +  dolibarr = with pkgs; stdenvNoCC.mkDerivation {
>
> +    pname = "dolibarr-src";
>
> +    inherit version;
>
> +    src = fetchFromGitHub {
>
> +      owner = "Dolibarr";
>
> +      repo = "dolibarr";
>
> +      rev = version;
>
> +      sha256 = "sha256-HMOYj93ZvqM0FQjt313yuGj/r9ELqQlnNkg/CxrBjRM=";
>
> +    };
>
> +    postPatch = ''
>
> +      sed -i \
>
> +        -e 's|\$conffile = .*|\$conffile = "${configFile}";|g' \
>
> +        -e 's|\$conffiletoshow = .*|\$conffiletoshow = "${configFile}";|g' \
>
> +        htdocs/filefunc.inc.php
>
> +      sed -i \
>
> +        -e 's|\$conffile = .*|\$conffile = "${configFile}";|g' \
>
> +        -e 's|\$conffiletoshow = .*|\$conffiletoshow = "${configFile}";|g' \
>
> +        htdocs/install/inc.php
>
> +    '';
>
> +    dontBuild = true;
>
> +    installPhase = ''
>
> +      mkdir -p "$out"
>
> +      cp -r * $out
>
> +    '';
>
> +  };
>
>
> THis should be in pkgs.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341593>:
>
> > @@ -0,0 +1,237 @@
>
> +{ config, lib, pkgs, options, ... }:
>
> +let
>
> +  cfg = config.services.dolibarr;
>
> +  app = "dolibarr";
>
> +
>
> +  myphp = pkgs.php;
>
> +  version = "15.0.3";
>
> +  configFile = "/etc/${app}/conf.php";
>
> +  dolibarr = with pkgs; stdenvNoCC.mkDerivation {
>
> +    pname = "dolibarr-src";
>
>
> ⬇️ Suggested change
>
> -    pname = "dolibarr-src";
>
> +    pname = "dolibarr";
>
>
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341656>:
>
> > @@ -0,0 +1,237 @@
>
> +{ config, lib, pkgs, options, ... }:
>
> +let
>
> +  cfg = config.services.dolibarr;
>
> +  app = "dolibarr";
>
>
> What is the intention to use this variable in a lot of places? It makes
> the code less readable.
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340127>:
>
> > +        $dolibarr_main_db_pass='${passwordPlaceholder}';
>
> +        $dolibarr_main_db_type='mysqli';
>
> +        $dolibarr_main_db_character_set='utf8';
>
> +        $dolibarr_main_db_collation='utf8_unicode_ci';
>
> +        $dolibarr_main_authentication='${app}';
>
> +        $dolibarr_main_prod='0';
>
> +        $dolibarr_main_force_https='0';
>
> +        $dolibarr_main_restrict_os_commands='mysqldump, mysql, pg_dump, pgrestore';
>
> +        $dolibarr_nocsrfcheck='0';
>
> +        $dolibarr_main_instance_unique_id='${uniqueIdPlaceholder}';
>
> +        $dolibarr_mailing_limit_sendbyweb='0';
>
> +        $dolibarr_main_distrib='standard';
>
> +      '';
>
> +    in stringAfter [ "etc" "groups" "users" ] ''
>
> +      # Setup folders in /var/lib/${app}/documents
>
> +      mkdir -p /var/lib/${app}/documents/{mycompany,medias,users,facture,propale,ficheinter,produit,doctemplates}
>
>
> We should use tmpfiles.d for that.
> ------------------------------
>
> In pkgs/development/python-modules/selenium/default.nix
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339508>:
>
> > @@ -31,6 +32,11 @@ buildPythonPackage rec {
>
>      cd py
>
>    '';
>
>
>
> +  postInstall = ''
>
> +    install -Dm 755 ../rb/lib/selenium/webdriver/atoms/getAttribute.js $out/${python.sitePackages}/selenium/webdriver/remote/getAttribute.js
>
>
> Might be worth adding the ref to upstream issue (SeleniumHQ/selenium#9917
> <https://github.com/SeleniumHQ/selenium/issues/9917>) as part of the
> changeset's comment so that we can easily check (using blame) when this
> workaround is no longer required.
>
> The real problem is that we can't easily run their bazel build
> infrastructure and I fail to understand what needs to be run to only
> install those files.
>
> as part of the changeset's comment
>
> I am not sure what you mean by that. You want to add it to this commit?
> ------------------------------
>
> In nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql
> <https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340027>:
>
> > @@ -0,0 +1,12228 @@
>
> +-- MariaDB dump 10.19  Distrib 10.6.8-MariaDB, for Linux (x86_64)
>
>
> Yes, we must do something about this file.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/185258#pullrequestreview-1095690511>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRCC4UIBVQGHVPFTQRTV4THDHANCNFSM55WD6QYA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
