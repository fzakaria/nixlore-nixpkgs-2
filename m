From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Wed, 23 Jun 2021 00:04:35 +0000
Message-ID: <127728.c866415953@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728#issuecomment-866415953
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure what's the right thing to do here now - sure, this would fix + circumvent the problem for this specific case, but I ran the following script to get some rough numbers on the usage of `QStandardPaths::findExecutable()` and I feel like we'll see this same problem in a lot other places as well:
```bash
for project in ${projects};                   
do
mkdir -p ~/tmp/kde/${project}
pushd ~/tmp/kde/${project}
curl https://invent.kde.org/groups/${project}/-/children.json\?per_page\=200 | \
  jq '.[]."relative_path"' -r | \
  xargs -I{} -n1 git clone --depth 1 https://invent.kde.org{}.git
popd
done
for project in ${projects};     
do
echo ${project}": "$(ack -ch 'QStandardPaths::findExecutable' kde/${project});
done
```

**Results:**
```
accessibility: 1
education: 54
frameworks: 113
games: 4
graphics: 34
kdevelop: 54
libraries: 9
maui: 0
multimedia: 50
network: 45
office: 26
pim: 53
plasma: 51
plasma-mobile: 0
sdk: 17
system: 15
utilities: 39
```

Are there better solutions, which could be applied upstream as well? I believe a KDE application launching another KDE application using `QStandardPaths::findExecutable()` + `QProcess()` (or the likes) is definitely not the right way to do it and the proper alternative seems to be [`KIO::ApplicationLauncherJob()`](https://api.kde.org/frameworks/kio/html/classKIO_1_1ApplicationLauncherJob.html), as otherwise the child process won't even get a new resource scope (e.g. when systemd user-session support is active) or could be properly tracked as application by the desktop environment.

When a regular system binary is executed (e.g. K3b executing `lame`), I can't think of an alternative right now.

Should we possibly get someone from upstream involved in this discussion or at least try to get one started on *#kde-devel:kde.org*?
