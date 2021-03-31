From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Wed, 31 Mar 2021 01:20:32 +0000
Message-ID: <117168.c810683164@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-810683164
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Really? `sensors` command doesn't read configuration files from /etc unless --config-file is explicitly specified.
> 
> /nix/store/vpk48kqrmk3im0nwkab2l4ywvwdv23c3-lm-sensors-3.6.0/bin/sensors uses the config I have locally set up.

@SuperSandro2000 
I have tried `sensors` many times. None of `/etc/sensors3.conf`, `/etc/sensors.conf`, `/etc/sensors.d/` applys to `/nix/store/vpk48kqrmk3im0nwkab2l4ywvwdv23c3-lm-sensors-3.6.0/bin/sensors`.  That's why I made this PR.  Now I have tried one more time. It still does not work.

Can you show me your `/etc/sensors.conf`?

Here is my `/etc/sensors.conf`, the chip `nct6792-*` is unique on my motherboard so it very likely does not apply to your computer.

```

chip "nct6792-*"

   # beeping appears to not work
   set beep_enable 1

   # voltages

   label   in0     "Vcore"
   compute in0     @*2, @/2
   set     in0_min 0.16
   set     in0_max 1.46
   set     in0_beep 1

   label   in2     "AVCC"
   set     in2_min 3.30 * 0.90
   set     in2_max 3.30 * 1.10

   label   in3     "+3.3V"
   set     in3_min 3.30 * 0.90
   set     in3_max 3.30 * 1.10

   label   in7     "3VSB"
   set     in7_min 3.30 * 0.90
   set     in7_max 3.30 * 1.10

   label   in8 "VBAT"
   set     in8_min 3.00 * 0.90
   set     in8_max 3.30 * 1.10

   label   in9 "+12V"
   compute in9 @*(53/8), @/(53/8)
   set     in9_min 12 * 0.90
   set     in9_max 12 * 1.10

   label   in13     "+5V"
   compute in13 @*(24/8), @/(24/8)
   set     in13_min 5 * 0.90
   set     in13_max 5 * 1.10

   # these are all zero
   ignore  in1
   ignore  in4
   ignore  in5
   ignore  in14

   # these have non-zero input, but are unknown
   ignore  in6
   ignore  in10
   ignore  in11
   ignore  in12

   # temperatures
   # not sure about temp2 and temp3 
   label   temp2 "VRM(?) temp"
   set temp2_max      55
   set temp2_max_hyst 50
   set temp2_beep 1
   label   temp3 "MB(?) temp"
   set temp3_max      55
   set temp3_max_hyst 50
   set temp3_beep 1
   label   temp7 "CPU temp"

   # temp2 has similar readings to temp3
   # other temps are zero or unreasonably high/low
   ignore  temp1
   ignore  temp4
   ignore  temp5
   ignore  temp6
   ignore  temp8
   ignore  temp9
   ignore  temp10

   # fans

   label fan1 "CHA_FAN1"
   set fan1_min 300
   set fan1_beep 1
   label fan2 "CPU_FAN1"
   set fan2_min 600
   set fan2_beep 1
   label fan3 "CHA_FAN2"
   set fan3_min 300
   set fan3_beep 1

   # these are not on the mainboard
   ignore  fan4
   ignore  fan5

   # misc

   ignore intrusion0
   ignore intrusion1
```
