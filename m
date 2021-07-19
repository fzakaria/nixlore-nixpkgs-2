From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkcut does not start CUPS print jobs
Date: Mon, 19 Jul 2021 20:25:03 +0000
Message-ID: <130351.c882836157@nixpkgs.nixlore.dev>
In-Reply-To: <130351@nixpkgs.nixlore.dev>
References: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351#issuecomment-882836157
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this, and under 'Setup' I do see my CUPS printers, so it looks like at least *something* works.

However, indeed when I send the job to the device, indeed I see nothing show up in the print queue. Looking at the inkcut logs, however, all looks fine:

```
2021-07-19 21:34:23,609 | INFO    | inkcut | device | Connecting to device
2021-07-19 21:34:23,609 | INFO    | inkcut | device | Processing job
2021-07-19 21:34:23,610 | DEBUG   | inkcut | device | connect
2021-07-19 21:34:23,622 | DEBUG   | inkcut | -> HP-LaserJet-4100 | IN;
2021-07-19 21:34:23,624 | DEBUG   | inkcut | HP-LaserJet-4100 | opened
2021-07-19 21:34:23,626 | INFO    | inkcut | device | Working...
2021-07-19 21:34:23,633 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PU1376,1412;
2021-07-19 21:34:23,637 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD852,1362;
2021-07-19 21:34:23,639 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD446,1698;
2021-07-19 21:34:23,640 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD396,2222;
2021-07-19 21:34:23,641 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD732,2628;
2021-07-19 21:34:23,643 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1256,2678;
2021-07-19 21:34:23,644 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1662,2343;
2021-07-19 21:34:23,645 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1712,1818;
2021-07-19 21:34:23,646 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1376,1412;
2021-07-19 21:34:23,647 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PU1217,120;
2021-07-19 21:34:23,649 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD577,113;
2021-07-19 21:34:23,649 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD120,560;
2021-07-19 21:34:23,651 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD113,1200;
2021-07-19 21:34:23,652 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD560,1657;
2021-07-19 21:34:23,653 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1200,1664;
2021-07-19 21:34:23,654 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1657,1217;
2021-07-19 21:34:23,655 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1664,577;
2021-07-19 21:34:23,655 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PD1217,120;
2021-07-19 21:34:23,657 | DEBUG   | inkcut | -> HP-LaserJet-4100 | PU0,0;
2021-07-19 21:34:23,657 | DEBUG   | inkcut | device | finish
2021-07-19 21:34:23,657 | DEBUG   | inkcut | -> HP-LaserJet-4100 | IN;
2021-07-19 21:34:23,657 | DEBUG   | inkcut | device | disconnect
2021-07-19 21:34:23,657 | DEBUG   | inkcut | HP-LaserJet-4100 | closed
```

Showing the 'completed jobs' in CUPS doesn't show this one, though - not as 'cancelled' either.

Adding some more diagnostic logging (https://github.com/inkcut/inkcut/pull/312) revealed that twisted is trying to run /usr/bin/lpr, which is of course not where that tool is located in NixOS. Making that an absolute path into the nix store seemed to help (at least things showed up in my CUPS queue, haven't tested with an actual plotter).
