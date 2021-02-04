From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The globalRedirect and enableACME options under services.nginx.virtualHosts produce a broken nginx config when used together
Date: Thu, 04 Feb 2021 16:24:39 +0000
Message-ID: <111939.c773433616@nixpkgs.nixlore.dev>
In-Reply-To: <111939@nixpkgs.nixlore.dev>
References: <111939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111939#issuecomment-773433616
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this issue quite easily with the following change:

```diff
 {
   security.acme.acceptTerms = true;
   security.acme.email = "YOUR_EMAIL_ADDRESS";
   networking.firewall.allowedTCPPorts = [ 80 443 ];
   services.nginx.enable = true;
   services.nginx.virtualHosts.redirector = {
     addSSL = true;
     enableACME = true;
     serverName = "example.com";
-    globalRedirect = "www.example.com";
+    locations."/".return = "301 https://www.example.com$request_uri";
   };
 }
```

Whether the above is really a bug, or whether it's expected behaviour (the option name is "*global* redirect", after all), is still up for debate, I guess. :)
