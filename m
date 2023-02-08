From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redmine: Repository integration
Date: Wed, 08 Feb 2023 04:56:48 +0000
Message-ID: <215252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215252
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem statement
Redmine allows integrating repositories into projects, which allows e.g. referencing commits in tickets. Small repositories can just be added and Redmine is able to import the commits into its database. Unfortunately, Redmine times out on large repositories since the import takes much longer. That might depend on the web server settings. However, Redmine also is able to import the repositories using an "offline" method instead of the web interface, which is a shell command.

Once the desired repository was imported, and if the repository gets updated frequently, Redmine is able to handle future commits of that repository on its own without running that command.

### Question
Should we add that command to the systemd unit file and run it on each startup?

What could be another solution? How about adding an additional script, which can be run by the user?

### Related links
* https://www.redmine.org/projects/redmine/wiki/redminerepositories#Attaching-an-existing-repository-to-a-project

@aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215252
