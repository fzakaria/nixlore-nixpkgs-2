From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: EASYROAM
Date: Mon, 01 May 2023 02:13:00 +0000
Message-ID: <228158.c1529257329@nixpkgs.nixlore.dev>
In-Reply-To: <228158@nixpkgs.nixlore.dev>
References: <228158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228158#issuecomment-1529257329
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Those scripts are not needed on NixOS (or anywhere, really, connecting to eduroam is actually easy).

On NixOS, you can conveniently use wpa_supplicant declaratively:
```nix
{
  networking.wireless = {
    enable = true;
    networks = {
      "eduroam" = {
        auth = ''
          key_mgmt=WPA-EAP
          pairwise=CCMP
          auth_alg=OPEN
          eap=PEAP
          identity="12345678@example.com"
          password="my cool secret pass"
          phase2="auth=MSCHAPV2"
        '';
      };
    };
  };
}
```
