From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Mon, 07 Aug 2023 08:46:13 +0000
Message-ID: <246461.c1667451339@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1667451339
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this should not be closed.

I just tested the schema_version pinning:

1. I setup a VM using git rev. 04af42f3b31
2. I added this to my config:

```
    # AdGuard Home
    services.adguardhome = {
        enable = true;
        openFirewall = true;
        settings = {
            bind_port = 3000;
            users = [ {
                name = "myUser";
                password = "$........";
            } ];
            upstream_dns =  [ "127.0.0.1:5335" ];
            schema_version = 20;
        };
    };
```

3. That worked fine.
4. Then I updated unstable to rev. 5a8e9243812b
5. I restarted and it failed to start AGH:

```
grep schema_version /data/AdGuardHome/AdGuardHome.yaml
schema_version: 24
```

6. I then stopped AGH
7. I deleted the `/data/AdGuardHome/AdGuardHome.yaml` file
8. I restart AGH:

```
systemctl stop adguardhome.service
cd /data/AdGuardHome/
rm AdGuardHome.yaml
systemctl restart adguardhome.service
grep schema_version /data/AdGuardHome/AdGuardHome.yaml
schema_version: 24
```

~~Also the upstream_dns that I set using declarative options does not get reset after deleting the file (as is the same with basically any other option that I set):~~
That was just me not really knowing the syntax. This works:

```
            dns = {
                upstream_dns = [ "127.0.0.1:5335" ];
                rewrites = [
                    {   domain = "sub.domain.tld";
                        answer = "192.168.0.99; }
                    {   domain = "my.domain.tld";
                        answer = "192.168.0.44; }
                ];
            filters = [
                {   enabled = true;
                    url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
                    name = "AdGuard DNS filter";
                    id = 1; }
                {   enabled = true;
                    url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt";
                    name = "AdAway Default Blocklist";
                    id = 2; }
            ];
            tls = {
                enabled = true;
                server_name = "dns2.domain.tld";
                certificate_path = "/data/acme/fullchain.cer";
                private_key_path = "/data/acme/dns2.domain.tld.key";
            };
```
