From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MeTube - Youtube-DL Web GUI
Date: Thu, 13 Jun 2024 12:44:42 +0000
Message-ID: <178051.c2165553186@nixpkgs.nixlore.dev>
In-Reply-To: <178051@nixpkgs.nixlore.dev>
References: <178051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178051#issuecomment-2165553186
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NUR
package https://github.com/nix-community/nur-combined/blob/master/repos/dukzcry/pkgs/metube.nix#L40
module https://github.com/nix-community/nur-combined/blob/master/repos/dukzcry/modules/metube.nix
usage
```nix
  services.metube.enable = true;
  services.metube.settings = {
    PORT = "8081";
    DOWNLOAD_DIR = "/data/youtube";
    DELETE_FILE_ON_TRASHCAN = "true";
  };
  services.metube.ytdlSettings = {
    writethumbnail = true;
    postprocessors = [
      {key = "FFmpegMetadata"; add_metadata = "True";}
      {key = "EmbedThumbnail";}
      {key = "FFmpegThumbnailsConvertor"; format = "jpg"; when = "before_dl"; }
      {key = "SponsorBlock"; categories = [ "sponsor" ]; }
      {key = "ModifyChapters"; remove_sponsor_segments = [ "sponsor" ]; }
    ];
  };
```
