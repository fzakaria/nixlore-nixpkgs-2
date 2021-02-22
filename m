From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 17:13:29 +0000
Message-ID: <113244.r595469731@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#pullrequestreview-595469731
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With the addition of the default nginx setup, I think its worth considering a restructuring of the module in this type of way:
```
services.sourcehut = {
  enable = true; # enable core module
  globalDomain = "sr.ht";
  environment = "production";
  siteName = "sourcehut";
  siteBlurb = "the hacker's forge";
  ownerName = "sircmpwn";
  ...
  secretKey = "";
  ...
  smtp = {
    pgpKey = "";
    ...
    host = "localhost";
    port = "587";
    ...
  };
  services = { 
    meta = {
        enable = true; # enable sub module 'meta'
        port = 5000;
        apiPort = 5100;
        registration = false;
        welcomeEmails = false;
        ...
        nginx = {
          enable = true;
          forceSSL = true;
          useACME = true;
         # where service resides based on config.services.sourcehut.globalDomain
          name = "meta"; # becomes virtualHosts."meta.${config.services.sourcehut.globalDomain}"
        };
    };
    git = { 
      enable = true;
      port = 5001;
      apiPort = 5101;
      nginx = {
          enable = true;
          forceSSL = true;
          useACME = true;
          name = "code";
          ...
        };
      ... 
    };
    builds = { ... };
    ...
  };
};
```
Could it be arranged in this way to allow for easier customization of the `services.sourcehut.settings` sub-services options that would correspond with the nginx virtualHosts settings?  With the current module format, the build will fail with each nginx fqdn/port config that doesn't match up with this module's default.  And then from there, build all of the proper `origin = ${service-fqdn}` (within config.ini) and `services.nginx.virtualHosts.${service-fqdn}.locations."/".port = ${service-port}` (within nixos config) etc.

It was the first time I've enabled modules in the form of `services.sourcehut.services = []` and having the settings for each of those under `services.sourcehut.settings.<service>`. I think those two pieces should combine along with options for the nginx options including endpoint, ports, etc...
