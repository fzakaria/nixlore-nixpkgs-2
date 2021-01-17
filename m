From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 17 Jan 2021 19:15:11 +0000
Message-ID: <105560.c761864376@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-761864376
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you put the right domain in there? I had to load for example:
> 
> ```
> EAP-TTLS-ServerDomainMask=radius01.is.ed.ac.uk
> ```
> 
> instead of just `ed.ac.uk`.

Yes, I did, with my Uni's equivalent (`wifi.xxx.ac.uk`). Here's what I've found so far, which makes me think that perhaps something isn't quite right with either `iwd` or the way we package `iwd`:

When using `wpa_supplicant`, I don't give it a certificate and this is what the configuration looks like:
```
network={
    ssid="eduroam"
    key_mgmt=WPA-EAP
    identity="xxx@xxx.ac.uk"
    password="xxx"
    phase2="auth=MSCHAPV2"
}
```
That's all that's needed for `wpa_supplicant` to connect.

With `iwd`, one of the configurations looks like this:
```
[Security]
EAP-Method=PEAP
EAP-Identity=anonymous@xxx.ac.uk
EAP-PEAP-CACert=embed:xxx_eduroam_cert
EAP-PEAP-Phase2-Method=MSCHAPV2
EAP-PEAP-Phase2-Identity=xxx@xxx.ac.uk
EAP-PEAP-Phase2-Password=xxx
EAP-PEAP-ServerDomainMask=wifi.xxx.ac.uk

[Settings]
AutoConnect=false

[@pem@xxx_eduroam_cert]
-----BEGIN CERTIFICATE-----
xxxxxxxxxxx
-----END CERTIFICATE-----
```
I've tried variations with and without the cert. According to the manual page (iwd.network) omitting `EAP-PEAP-CACert` will make `iwd` not verify the certificate. However, even with this line omitted, `iwd` will still report `bad_certificate` in `dmesg`.
