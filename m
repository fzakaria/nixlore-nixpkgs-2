From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Fri, 05 Feb 2021 18:13:11 +0000
Message-ID: <111624.c774199216@nixpkgs.nixlore.dev>
In-Reply-To: <111624@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#issuecomment-774199216
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sucessfully tested the module with
```
  services.thinkfan = {
    enable = true;
    sensors = [
      { type = "hwmon";
        query = "/sys/class/hwmon";
      name = "coretemp";
      indices = [ 1 2 3 ];
    } ];
  };
```

Works even after suspend resume.
The fact that `sensors` does not fully respect the structure of the original yaml file is a bit disturbing, but after reading carefully the option descriptions I could get it to work.
