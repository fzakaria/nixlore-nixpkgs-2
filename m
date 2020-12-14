From: "gtorrico" <gtorrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Mon, 14 Dec 2020 00:37:16 +0000
Message-ID: <103121.c744100208@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744100208
X-GitHub-Login: gtorrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man That fixed it for me! 

There was an error the first run because LetsEncrypt was busy, but it worked during the second run:
```
[19:29] gtorrico@localhost ~/work/zother/nixpkgs git[m1cr0man-acme-fixes:5074de]
% sudo nixos-rebuild test -I nixpkgs=.

● acme-example.org.service - Renew ACME certificate for example.org
     Loaded: loaded (/nix/store/5ih39vi6wx790aw5nyhslj8j7nz2smb4-unit-acme-example.org.service/acme-example.org.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2020-12-13 19:28:14 EST; 1s ago
TriggeredBy: ● acme-example.org.timer
    Process: 677 ExecStart=/nix/store/g9c7wwcb5fmkh9k8yd072hdajn1i4pjy-unit-script-acme-example.org-start/bin/acme-example.org-start (code=exited, status=1/
FAILURE)
   Main PID: 677 (code=exited, status=1/FAILURE)
         IP: 724B in, 724B out
        CPU: 30ms

Dec 13 19:28:14 localhost systemd[1]: Starting Renew ACME certificate for example.org...
Dec 13 19:28:14 localhost acme-example.org-start[688]: 2020/12/13 19:28:14 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/dir
ectory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
Dec 13 19:28:14 localhost systemd[1]: acme-example.org.service: Main process exited, code=exited, status=1/FAILURE
Dec 13 19:28:14 localhost systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
Dec 13 19:28:14 localhost systemd[1]: Failed to start Renew ACME certificate for example.org.
Dec 13 19:28:14 localhost systemd[1]: acme-example.org.service: Consumed 30ms CPU time, received 724B IP traffic, sent 724B IP traffic.

[19:29] gtorrico@localhost ~/work/zother/nixpkgs git[m1cr0man-acme-fixes:5074de]
% sudo systemctl status acme-example.org.service
● acme-example.org.service - Renew ACME certificate for example.org
     Loaded: loaded (/nix/store/5ih39vi6wx790aw5nyhslj8j7nz2smb4-unit-acme-example.org.service/acme-example.org.service; enabled; vendor preset: enabled)
     Active: inactive (dead) since Sun 2020-12-13 19:29:26 EST; 1min 19s ago
TriggeredBy: ● acme-example.org.timer
    Process: 1671 ExecStart=/nix/store/g9c7wwcb5fmkh9k8yd072hdajn1i4pjy-unit-script-acme-example.org-start/bin/acme-example.org-start (code=exited, status=>
    Process: 1708 ExecStartPost=/nix/store/7grfn0rn97jlc2sjn55ld40hfr754x3s-acme-postrun (code=exited, status=0/SUCCESS)
   Main PID: 1671 (code=exited, status=0/SUCCESS)
         IP: 31.0K in, 12.4K out
        CPU: 96ms
        
Dec 13 19:29:25 localhost acme-example.org-start[1674]: 2020/12/13 19:29:25 [INFO] [*.example.org] acme: Cleaning DNS-01 challenge
Dec 13 19:29:26 localhost acme-example.org-start[1674]: 2020/12/13 19:29:26 [INFO] [*.example.org] acme: Validations succeeded; requesting certificates
Dec 13 19:29:26 localhost acme-example.org-start[1674]: 2020/12/13 19:29:26 [INFO] [*.example.org] Server responded with a certificate.
Dec 13 19:29:26 localhost acme-example.org-start[1671]: Installing new certificate
Dec 13 19:29:26 localhost acme-example.org-start[1703]: 'certificates/_.example.org.crt' -> 'out/fullchain.pem'
Dec 13 19:29:26 localhost acme-example.org-start[1704]: 'certificates/_.example.org.key' -> 'out/key.pem'
Dec 13 19:29:26 localhost acme-example.org-start[1705]: 'certificates/_.example.org.issuer.crt' -> 'out/chain.pem'
Dec 13 19:29:26 localhost systemd[1]: acme-example.org.service: Succeeded.
Dec 13 19:29:26 localhost systemd[1]: Finished Renew ACME certificate for example.org.
Dec 13 19:29:26 localhost systemd[1]: acme-example.org.service: Consumed 96ms CPU time, received 30.9K IP traffic, sent 12.4K IP traffic.
```
