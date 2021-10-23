From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Sat, 23 Oct 2021 16:02:36 +0000
Message-ID: <137649.c950173416@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-950173416
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmc-figueira Can you share your exact config related to Firefox so that I can try it? Last time I checked I still had the same problems in 93.

In `sway.extraPackages`, add `firefox-wayland` to the list of packages.

Then, in `home-manager.users.jmc-figueira.programs`:

```Nix
firefox = {
  enable = true;

  package = pkgs.firefox-wayland;

  extensions = with pkgs.nur.repos.rycee.firefox-addons; [
    ublock-origin
    reddit-enhancement-suite
    facebook-container
    multi-account-containers

  ];
  profiles = {
    jmc-figueira = {
      settings = {
        "browser.disableResetPrompt" = true;
        "browser.search.region" = "PT";
        "browser.download.useDownloadDir" = false;
        "browser.download.panel.shown" = true;
        "browser.newtabpage.activity-stream.topSitesRows" = 2;
        "browser.startup.page" = 3;
        "browser.toolbars.bookmarks.visibility" = "never";
        # "browser.uiCustomization.state"
        "browser.urlbar.matchBuckets" = "general:5,suggestion:infinity";
        "browser.uidensity" = 0;
        "browser.contentblocking.category" = "custom";
        "devtools.theme" = "dark";
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_ever_enabled" = true;
        "extensions.activeThemeID" = "firefox-dark@mozilla.org";
        "font.default.x-western" = "sans-serif";
        "fission.autostart" = true;
        "intl.accept_languages" = "pt-pt,pt,eo,en,en-us";
        "intl.locale.requested" = "pt-PT";
        "network.IDN_show_punycode" = true;
        "network.dns.disablePrefetch" = true;
        "network.http.speculative-parallel-limit" = 0;
        "network.http.http3.enabled" = true;
        "network.predictor.enabled" = false;
        "network.prefetch-next" = false;
        "network.trr.mode" = 3;
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
        "privacy.webrtc.legacyGlobalIndicator" = false;
        "signon.rememberSignons" = false;
        "gfx.webrender.all" = true;
        "media.ffmpeg.vaapi.enabled" = true;
        "media.ffvpx.enabled" = false;
        "media.rdd-vpx.enabled" = false;
        # "gfx.webrender.all" = false;
        # "media.ffmpeg.vaapi.enabled" = false;
        # "media.ffvpx.enabled" = true;
      };
    };
  };
};
```

EDIT: shouldn't make a difference, but for completeness' sake, I also have this in `home-manager.users.jmc-figueira`:

```Nix
xdg = {
  mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = [ "${pkgs.firefox-wayland}/share/applications/firefox.desktop" ];
    };
  };
};
```
