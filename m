From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Mon, 12 Feb 2024 23:29:26 +0000
Message-ID: <216713.c1939779514@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#issuecomment-1939779514
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried this branch. What's a minimal configuration for making the webui work?
> 
> ```nix
> services.rutorrent.enable = true;
> services.rtorrent.enable = true;
> ```
> 
> Don't seem to cut it, no http server seems to be listening



```nix

{pkgs,...}: {
  services.rtorrent = {
    openFirewall = true;
    enable = true;
    port = 5000;
    # TODO my pkgs.rtorrent crashes due to bad addresses/pointers being used trough/because of/from/... libcrypto or sth dunno there is an issue on github
    # (maybe this is fixed already)
     package = pkgs.jesec-rtorrent;
  };
  
  services = {
    nginx = {
      enable = true;
      virtualHosts."127.0.0.1" = {
        enableACME = false;
        addSSL = false;
      };
    };
    rutorrent = {
      enable = true;
      hostName = "127.0.0.1";
      nginx = {
        enable =  true;
      };
      # they shouldn't be required with the default config but its pretty neat stuff that comes for free
      # basically as its part of the repo already
      plugins = [
        "httprpc"
        "data" # adds an http download optoion to the files tab 
        "diskspace"  #well shows diskspace
        "edit" # allows you to edit trackers of a torrent
        "erasedata"  # allows deleting a torrent AND erasing data
        "theme" #allows custom themes
        "trafic" #traffic stats (yes its spelled like this)
        "seedingtime" #see 
        "create"  #make torrents
        "rss" #can use feeds
        "throttle" #set speed limitations for torrents
        #"cookies" #if sb needs to auth to tracker with cookies
        #"retrackers" automatically adds our trackers tofiles
        "scheduler" #allows to set speed/ul/dl limitations based on daytime/time frames
        #"autotools" #do shit on lets say completed dl
        "datadir" #so you can change it
        "geoip" #so you can see nice lil country flags
        "tracklabels" # make a label for eachtracker
        "ratio" #ratio limits
        #"unpack" # so you can unrar/unzip downloaded shit
        "extsearch" # internal search function to many public/private trackers
        #"loginmgr" # for sites when cookies fail to use rss/pluginextsearch
        #"rssurlrewrite" # rewrite http links for rss feeds with regular expressions
        #"feeds"
        "mediainfo"
        #"history"
        "screenshots"
        "spectrogram" #show the spectogram of torrent files
        "_task" # dependency for some of the plugins
        "uploadeta" #shows ETA
        "bulk_magnet" #pulk operations with magnets
  
        "check_port" #check if were connectable
        "filedrop" #drop files into it (multiple)
        "source" #download torrent file from ui back to client
        "_getdir" #comfortable host fs navitator bar
      ];
    };
  };
}
```

seems to work for me 

![image](https://github.com/NixOS/nixpkgs/assets/125610892/92b4266c-fa2e-464b-94ef-479849ffd51d)
