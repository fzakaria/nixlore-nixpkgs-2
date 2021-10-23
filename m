From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Sat, 23 Oct 2021 18:06:26 +0000
Message-ID: <137649.c950190654@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-950190654
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no. The flickers are still here for me with the following config.


```nix
{
    enable = true;
    package = pkgs.firefox-wayland;

    extensions = with pkgs.nur.repos.rycee.firefox-addons; [ tridactyl ];
    profiles = {
      default = {
        isDefault = true;
        settings = {

          "beacon.enabled" = false;
          "browser.send_pings" = false;
          "browser.tabs.closeWindowWithLastTab" = false;
          "browser.uidensity" = 1; # Dense. THIS SAME AS COMPACT MODE.
          "browser.urlbar.placeholderName" = "DuckDuckGo";
          "dom.battery.enabled" = false;
          "dom.event.clipboardevents.enabled" = false;
          "experiments.activeExperiment" = false;
          "experiments.enabled" = false;
          "experiments.supported" = false;
          "extensions.pocket.enabled" = false;
          "gfx.webrender.all" = true;
          "media.ffmpeg.vaapi.enabled" = true;
          "media.ffvpx.enabled" = false;
          "media.rdd-vpx.enabled" = false;
          "gfx.webrender.compositor.force-enabled" = true;
          "network.IDN_show_punycode" = true;
          "privacy.donottrackheader.enabled" = true;
          "privacy.donottrackheader.value" = 1;

          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;

          "privacy.firstparty.isolate" = true;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

          "toolkit.telemetry.enabled" = false;
          "toolkit.telemetry.unified" = false;
          "toolkit.telemetry.archive.enabled" = false;

          # Disable site reading installed plugins.
          # "plugins.enumerable_names" = "blank";
          # Hide bookmarks toolbar in all pages
          "browser.toolbars.bookmarks.visibility" = "never";
          # Remove those extra empty spaces in both sides
          "browser.uiCustomization.state" = ''
            {"placements":{"widget-overflow-fixed-list":[],"nav-bar":["back-button","forward-button","stop-reload-button","urlbar-container","downloads-button","fxa-toolbar-menu-button"],"toolbar-menubar":["menubar-items"],"TabsToolbar":["tabbrowser-tabs","new-tab-button","alltabs-button"],"PersonalToolbar":["import-button","personal-bookmarks"]},"seen":["developer-button"],"dirtyAreaCache":["nav-bar","PersonalToolbar"],"currentVersion":17,"newElementCount":4}
          '';
        };

        userChrome = ''

          :root:not([customizing]) #navigator-toolbox{ display: grid; grid-template-rows: auto }
          :root:not([customizing]) #navigator-toolbox > *{ grid-area: 1/1; }
          :root:not([customizing]) #titlebar{ -moz-appearance: none !important; }

          /* -moz-appearance: none on titlebar breaks window margins, so re-adjust that */
          @media (-moz-os-version: windows-win10){

            :root[sizemode="maximized"]:not([inDOMFullscreen]){ margin-top: 8px !important; }

            @media screen and (min-resolution: 1.25dppx){
              :root[sizemode="maximized"]:not([inDOMFullscreen]){ margin-top: 7px !important; }
            }
            @media screen and (min-resolution: 1.5dppx){
              :root[sizemode="maximized"]:not([inDOMFullscreen]){ margin-top: 6px !important; }
            }
            @media screen and (min-resolution: 2dppx){
              :root[sizemode="maximized"]:not([inDOMFullscreen]){ margin-top: 5px !important; }
            }
          }
          #urlbar-container{ margin-top: 1px }
          :root[sessionrestored] #nav-bar:not([customizing]){
            transform: rotateX(90deg);
            transition: transform 67ms linear, opacity 0ms linear 67ms !important;
            opacity: 0;
            z-index: 3;
          }
          :root[sessionrestored] #nav-bar:focus-within{
            transform: rotateX(0deg);
            opacity: 1;
            transition-delay: 0ms, 0ms !important;
          }

          /* This enables compatibility with autohide_bookmarks_toolbar.css */
          #PersonalToolbar{ margin-top: var(--tab-min-height) !important; }
        '';
      };

    };
  }```
