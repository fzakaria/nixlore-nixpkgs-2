From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dictdDBs.wordnet: convert python script to python 3
Date: Mon, 09 Jan 2023 22:52:17 +0000
Message-ID: <209961.patch.f3e33d3ae650@nixpkgs.nixlore.dev>
In-Reply-To: <209961@nixpkgs.nixlore.dev>
References: <209961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209961/commits/f3e33d3ae65068776623e98b4b2a2ad623e690d2
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/wordnet_structures.py | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/dict/wordnet_structures.py b/pkgs/servers/dict/wordnet_structures.py
index 6a88427c5da1..72d91e64ab42 100644
--- a/pkgs/servers/dict/wordnet_structures.py
+++ b/pkgs/servers/dict/wordnet_structures.py
@@ -262,7 +262,7 @@ original version.\n\n
       self.dict_entry_write(file_index, file_data, '00-database-url', '00-database-url\n%s\n' % self.wn_url)
 
      
-      words = self.word_data.keys()
+      words = list(self.word_data.keys())
       words.sort()
       for word in words:
          for wi in self.word_data[word]:
@@ -306,14 +306,14 @@ if (__name__ == '__main__'):
    wnd = WordnetDict(wn_url=options.wn_url, desc_short=options.desc_short, desc_long=options.desc_long)
    
    for i in range(0,len(args),2):
-      print 'Opening index file %r...' % args[i]
+      print('Opening index file %r...' % args[i])
       file_index = file(args[i])
-      print 'Opening data file %r...' % args[i+1]
+      print('Opening data file %r...' % args[i+1])
       file_data = file(args[i+1])
-      print 'Parsing index file and data file...'
+      print('Parsing index file and data file...')
       wnd.wn_dict_add(file_index, file_data)
 
-   print 'All input files parsed. Writing output to index file %r and data file %r.' % (options.oi, options.od)
+   print('All input files parsed. Writing output to index file %r and data file %r.' % (options.oi, options.od))
    
    wnd.dict_generate(file(options.oi, 'w'),file(options.od, 'w'))
-   print 'All done.' 
+   print('All done.') 
