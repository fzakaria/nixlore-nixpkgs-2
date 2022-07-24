From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin "Show Hidden Places" Option is greyed out
Date: Sun, 24 Jul 2022 21:02:47 +0000
Message-ID: <182350.c1193393699@nixpkgs.nixlore.dev>
In-Reply-To: <182350@nixpkgs.nixlore.dev>
References: <182350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182350#issuecomment-1193393699
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some searching and eventually realized that the data is stored in `$HOME/.local/share/user-places.xbel`. This then lead me to the following

https://bugs.kde.org/show_bug.cgi?id=404199. Seems to have identical symptoms including not being able to click the "show hidden sections button" [comment 2]. Although this bug was reported in 2019, the cause was given to be weird file corruption.

If regenerating the file fixes the issue, do you mind inspecting the contents of the file? I believe the interesting part may be within the `metadata` tag. For comparison, this is the current contents of mine
```
<metadata owner="http://www.kde.org">
 <kde_places_version>4</kde_places_version>
 <GroupState-Places-IsHidden>false</GroupState-Places-IsHidden>
 <GroupState-Remote-IsHidden>false</GroupState-Remote-IsHidden>
 <GroupState-Devices-IsHidden>false</GroupState-Devices-IsHidden>
 <GroupState-RemovableDevices-IsHidden>false</GroupState-RemovableDevices-IsHidden>
 <GroupState-Tags-IsHidden>false</GroupState-Tags-IsHidden>
 <withBaloo>true</withBaloo>
 <GroupState-SearchFor-IsHidden>true</GroupState-SearchFor-IsHidden>
 <GroupState-RecentlySaved-IsHidden>true</GroupState-RecentlySaved-IsHidden>
 <withRecentlyUsed>true</withRecentlyUsed>
</metadata>
```
