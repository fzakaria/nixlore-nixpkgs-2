From: "jrhahn" <jrhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: unstable-20200416 -> v1.7.2
Date: Sun, 20 Dec 2020 23:21:43 +0000
Message-ID: <106728.c748685900@nixpkgs.nixlore.dev>
In-Reply-To: <106728@nixpkgs.nixlore.dev>
References: <106728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106728#issuecomment-748685900
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me when taking the following steps (using a Dell 3100 Docking Station):
1. Unplug the docking station and plug in again
2. Run the following script:


```sh
#!/usr/bin/env bash
# Activate external, USB-driven monitors.

for x in `xrandr --listproviders | grep "Provider " | awk '{print $2}' | awk -F\: '{print $1}'`; 
do 
    if [ $x -gt 0 ]; 
    then 
        xrandr --setprovideroutputsource $x 0; 
    fi; 
done;
```
