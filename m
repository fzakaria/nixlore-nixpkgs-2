From: "456634" <456634@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Tue, 12 Nov 2024 18:02:26 +0000
Message-ID: <218878.c2471223335@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2471223335
X-GitHub-Login: 456634
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone. I've been trying for days now to connect Collabora from the unstable channel to my Nextcloud. I've encountered multiple issues, including problems with the proxy settings. In parallel, I also set up the Docker image for testing purposes as described here (though I had to adjust the proxy configuration here as well):
https://discourse.nixos.org/t/enabling-nextcloud-office/31349/3

**1. Proxy Settings**
I resolved the issue mentioned by  @amalgame21 regarding the order of locations by using priority (the default priority is 1000). I'm not sure if this is the correct solution or just a symptom fix. Without setting the priority to 1001, Nextcloud cannot open documents and reports an error with the proxy settings.

**2. Error Messages When Opening a Document** (after proxy  fix)
```
coolwsd[761422]: wsd-761422-761661 2024-11-12 18:35:05.273980 +0100 [ websrv_poll ] ERR  FileServerRequestHandler: File not found: Invalid URI request: [/browser/24.04.6.1/branding.css].| wsd/FileServer.cpp:747
coolwsd[761422]: wsd-761422-761661 2024-11-12 18:35:05.274194 +0100 [ websrv_poll ] ERR  FileServerRequestHandler: File not found: Invalid URI request: [/browser/24.04.6.1/branding.js].| wsd/FileServer.cpp:747
coolwsd[761422]: wsd-761422-761661 2024-11-12 18:35:05.306096 +0100 [ websrv_poll ] ERR  FileServerRequestHandler: File not found: Invalid URI request: [/browser/24.04.6.1/branding-desktop.css].| wsd/FileServer.cpp:747
```
I don’t get these messages with the Docker image. So far, I haven’t been able to determine if this has any impact.

**3. PDF Conversion, Downloading, and Printing Not Possible**
```
coolwsd[761702]: frk-761620-761620 2024-11-12 18:13:56.621970 +0100 [ forkit ] INF  Forkit initialization complete: setting log-level to [warning] as configured.| kit/ForKit.cpp:828
coolwsd[761702]: kit-761702-761702 2024-11-12 18:37:31.780728 +0100 [ kitbroker_002 ] ERR  ToMaster-014: error: cmd=exportas kind=saveasfailed| common/Session.hpp:172
coolwsd[761702]: kit-761702-761702 2024-11-12 18:37:31.780766 +0100 [ kitbroker_002 ] ERR  ToMaster-014: CALLBACK_ERROR: {
coolwsd[761702]:     "code": "0x20d(Error Area:Io Class:General Code:13) arg1=SfxBaseModel::impl_store <file:\/\/\/tmp\/New%20document.pdf> failed: 0xc10(Error Area:Io Class:Write Code:16) at \/build\/core\/sfx2\/source\/doc\/sfxbasemodel.cxx:3277 at \/build\/core\/sfx2\/source\/doc\/sfxbasemodel.cxx:1825",
coolwsd[761702]:     "kind": "",
coolwsd[761702]:     "cmd": "",
coolwsd[761702]:     "message": "General Error.\nGeneral input\/output error."
coolwsd[761702]: }
coolwsd[761702]: | kit/ChildSession.cpp:3339
coolwsd[761702]: kit-761702-761702 2024-11-12 18:37:31.780795 +0100 [ kitbroker_002 ] ERR  ToMaster-014: error: cmd= kind= code=0x20d(Error Area:Io Class:General Code:13) arg1=SfxBaseModel::impl_store <file:///tmp/New%20document.pdf> failed: 0xc10(Error Area:Io Class:Write Code:16) at /build/core/sfx2/source/doc/sfxbasemodel.cxx:3277 at /build/core/sfx2/source/doc/sfxbasemodel.cxx:1825| common/Session.hpp:166
coolwsd[761422]: wsd-761422-762689 2024-11-12 18:37:31.780917 +0100 [ docbroker_002 ] ERR  ToClient-014: exportas error failure: saveasfailed| wsd/ClientSession.cpp:1885
coolwsd[761422]: wsd-761422-762689 2024-11-12 18:37:31.780972 +0100 [ docbroker_002 ] ERR  ToClient-014:  error failure: | wsd/ClientSession.cpp:1885
```
Printing in general, as well as converting and downloading PDFs, is not possible. This works without any issues in the Docker image.

Overall, the Docker image seems to work fine except for the proxy fix.

   There’s only one message which, to me, seems more like a Docker issue (update: fixed)
```
collabora[733757]: frk-00019-00019 2024-11-12 17:09:30.433812 +0000 [ forkit ] WRN  The systemplate directory [/opt/cool/systemplate] is read-only, and at least [/opt/cool/systemplate//etc/hosts] is out-of-date. Will have to clone dynamic elements of systemplate to the jails. To restore optimal performance, make sure the files in [/opt/cool/systemplate/etc] are up-to-date.| common/JailUtil.cpp:585
```
(I’m not familiar with Docker and didn’t want to change it).
Fix this with:
```
podman exec -u 0 <container-id-oder-name> coolconfig update-system-template
```
  Nextcloud Config
```
{config, pkgs, ...}: let cfg = config.services.nextcloud; in {
      services.nextcloud = {
        enable = true;
        package = pkgs.nextcloud29;
        hostName = "cloud.<domain>.com";
        database.createLocally = true;
        config = {
          dbtype = "mysql";
          adminuser = "admin";
          adminpassFile = "/etc/nextcloud-admin-pass";
        };
        configureRedis = true;
        phpOptions = {
          "opcache.interned_strings_buffer" = "64";
          "opcache.memory_consumption" = "256";
        };
        settings = {
          log_type = "syslog";
          default_locale = "de_DE";
          default_phone_region = "DE";
          allow_user_to_change_display_name = true;
          maintenance_window_start = 3;
        };
        https = true;
        appstoreEnable = true;
        autoUpdateApps.enable = true;
      };

      services.nginx.virtualHosts.${cfg.hostName} = {
        forceSSL = true;
        enableACME = true;
      };
    }
```
  Collabora Config
```
{config, lib, pkgs-unstable, ...}: {     
      imports = ["${nixpkgs-unstable}/nixos/modules/services/web-apps/collabora-online.nix"];      
      services.collabora-online = {
        enable = true;
        port = 9980;
        aliasGroups = [{
          host = "https://cool.<domain>.com"; 
          aliases = ["https://cloud.<domain>.com:443"];
        }];
        extraArgs = [
          "--o:ssl.enable=false"
          "--o:ssl.termination=true"        
        ];
        package = pkgs-unstable.collabora-online;
      };
     
      services.nginx.virtualHosts."cool.<domain>.com" = {
        forceSSL = true;
        enableACME = true;
        locations = let proxyPass = "http://127.0.0.1:9980"; in {
          # static files
          "^~ /browser".proxyPass = proxyPass;
         
          # WOPI discovery URL
          "^~ /hosting/discovery".proxyPass = proxyPass;
          
          # Capabilities
          "^~ /hosting/capabilities".proxyPass = proxyPass;
          
          # main websocket
          "~ ^/cool/(.*)/ws$" = {
            proxyPass = proxyPass;
            proxyWebsockets = true;
          };
          
          # download, presentation and image upload
          "~ ^/(c|l)ool" = {
            proxyPass = proxyPass;
            priority = 1001;
          };
          
          # Admin Console websocket
          "^~ /cool/adminws" = {
            proxyPass = proxyPass;
            proxyWebsockets = true;
          };
        };
      };
    }
```
  Nginx Config
```
      services.nginx = {
        enable = true;
        recommendedGzipSettings = true;
        recommendedProxySettings = true;
        recommendedTlsSettings = true;
        appendHttpConfig = ''server_names_hash_bucket_size 64;'';
        virtualHosts.default = {
          default = true;
          rejectSSL = true;
          locations."/".return = "404";
        };
      };
      systemd.services.nginx.serviceConfig = {
        ReadWritePaths = ["/var/www"];
        ProtectHome = "read-only";
      };
      networking.firewall.allowedTCPPorts = [80 443];
```
Can anyone confirm these issues with the pkgs or shed some light on them otherwise?
Thanks, and in general, thank you for providing the package @xzfc
