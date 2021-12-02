From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 02 Dec 2021 20:20:21 +0000
Message-ID: <119719.c984970762@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-984970762
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the same issue that @Pacman99 has hit. I am fronting everything with nginx and the following virtualhost entry:

```
        "seafile.example.com" = {                                                                              
          forceSSL = true;                                                                     
          enableACME = true;                                                                               
                                                                                                                                                                                                
          locations."/" = {
            proxyPass =
              "http://unix:/var/run/seahub/gunicorn.sock";
          };  
                                   
          locations."/seafhttp" = {
            proxyPass =                                             
              "http://127.0.0.1:${toString config.services.seafile.seafileSettings.fileserver.port}";
          };        
        }; 
        ```
