From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 05:09:20 +0000
Message-ID: <245184.rc1273004482@nixpkgs.nixlore.dev>
In-Reply-To: <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273004482
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +    systemd.services.audiobookshelf = {
> +      description = "Audiobookshelf is a self-hosted audiobook and podcast server";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {

I've just made my own little service config for this before I realised this PR was already here, and if I may offer a suggestion, it might be better to use systemd to pass the environment variables directly instead of using the bash script for the service for the sake of efficiency and reducing dependencies:

```
systemd.services.audiobookshelf = {
  description = "Self-hosted audiobook server for managing and playing audiobooks";
  environment = {
    NODE_ENV = "production";
    SOURCE = "nixpkgs";
    FFMPEG_PATH = "${pkgs.ffmpeg-full}/bin/ffmpeg";
    FFPROBE_PATH = "${pkgs.ffmpeg-full}/bin/ffprobe";
    TONE_PATH = "${pkgs.tone}/bin/tone";
    CONFIG_PATH="${cfg.configDir}";
    METADATA_PATH="${cfg.metadataDir}";
    PORT="${toString cfg.port}";
    HOST="${cfg.host}";
  };
  serviceConfig = {
    Type = "simple";
    StateDirectory = "audiobookshelf";
    ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.audiobookshelf}/opt/index.js";
    ExecReload = "${pkgs.util-linux}/bin/kill -HUP $MAINPID";
    Restart = "always";
    User = "audiobookshelf";
    Group = "audiobookshelf";
  };
  wantedBy = [ "multi-user.target" ];
  requires = [ "network.target" ];
};
```
This eliminates the need for invoking `bash` in the service file. While I realise the advantage of the wrapper for the regular package, I think the service file would be more efficient without the use of bash.
