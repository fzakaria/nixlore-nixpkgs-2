From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Fri, 29 Jul 2022 15:18:30 +0000
Message-ID: <113317.r1055719865@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#pullrequestreview-1055719865
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting to look good, but `postrunner version` gives me:
```
ERROR: Permission denied @ rb_sysopen - /home/aengelen/.postrunner/html/icons/last.png
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1415:in `initialize'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1415:in `open'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1415:in `block in copy_file'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1414:in `open'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1414:in `copy_file'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1379:in `copy'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:497:in `block in copy_entry'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1513:in `wrap_traverse'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1516:in `block in wrap_traverse'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1515:in `each'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1515:in `wrap_traverse'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:494:in `copy_entry'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:468:in `block in cp_r'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1589:in `block in fu_each_src_dest'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1603:in `fu_each_src_dest0'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1587:in `fu_each_src_dest'
/nix/store/55ywcfngxkymn252792i5mg6zd8glaqb-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:467:in `cp_r'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/ActivitiesDB.rb:339:in `create_auxdir'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/ActivitiesDB.rb:83:in `block in create_directories'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/ActivitiesDB.rb:82:in `each'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/ActivitiesDB.rb:82:in `create_directories'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/ActivitiesDB.rb:36:in `initialize'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/Main.rb:646:in `new'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/Main.rb:646:in `import_legacy_archive'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/Main.rb:311:in `execute_command'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner/Main.rb:79:in `main'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner.rb:24:in `<module:PostRunner>'
/nix/store/l962hj6g01y4xp8n4hdzh7jih5y4pw5z-ruby2.7.6-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/lib/postrunner.rb:22:in `<top (required)>'
/nix/store/zgfbxq6bsvf35bx5870b3cizd9w8n4wl-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/bin/postrunner:4:in `require'
/nix/store/zgfbxq6bsvf35bx5870b3cizd9w8n4wl-postrunner-1.0.5/lib/ruby/gems/2.7.0/gems/postrunner-1.0.5/bin/postrunner:4:in `<top (required)>'
/nix/store/fp9xmpa031yf4agzv04kicdnlkp4nj7d-postrunner-1.0.5/bin/postrunner:35:in `load'
/nix/store/fp9xmpa031yf4agzv04kicdnlkp4nj7d-postrunner-1.0.5/bin/postrunner:35:in `<main>'

*******************************************************************************
You have triggered a bug in PostRunner 1.0.5!
```
That does not seem good?

This file was just created by postrunner itself:
```
-r--r--r-- 1 aengelen users 1.2K Jul 29 17:18 /home/aengelen/.postrunner/html/icons/last.png
```
