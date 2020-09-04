From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Fri, 04 Sep 2020 19:48:43 +0000
Message-ID: <97152.c687348004@nixpkgs.nixlore.dev>
In-Reply-To: <97152@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#issuecomment-687348004
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil here's the config again:
```
packetbeat = {
    enable = true;
    package = pkgs.packetbeat7;
    settings = {
      name = config.networking.hostName;
      packetbeat = {
        interfaces = {
          device = "ens3";
          type = "af_packet";
          ignore_outgoing = true;
        };
        protocols = {
          tls = {
            ports = [ 443 993 995 5223 8443 8883 9243 ];
            send_certificates = true;
            include_raw_certificates = false;
            include_detailed_fields = true;
            fingerprints = [ "md5" "sha1" "sha256" ];
          };
        };
      };
      output = {
        elasticsearch = lib.mkForce {};
        file = {
          path = "/var/log/packetbeat";
          filename = "packetbeat.log";
          rotate_every_kb = "102400";
          number_of_files = "20";
        };
      };
      fields = {
        env = "utility";
      };
      processors = [ "add_host_metadata: ~" ];
    };
  };
```
