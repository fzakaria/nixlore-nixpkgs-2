From: "HGStyle" <HGStyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zipalign
Date: Sat, 11 Feb 2023 19:07:27 +0000
Message-ID: <215861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215861
X-GitHub-Login: HGStyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its a package needed for APK signing and some other Android things

zipalign -- zip archive alignment tool

usage: zipalign [-f] [-p] [-v] [-z] <align> infile.zip outfile.zip
       zipalign -c [-p] [-v] <align> infile.zip

  -c : check alignment only (does not modify file)
  -f : overwrite existing outfile.zip
  -p : memory page alignment for stored shared object files
  -v : verbose output
  -z : recompress using Zopfli
  <align> is in bytes, e.g. "4" provides 32-bit alignment
  infile.zip is an existing Zip archive
  outfile.zip will be created

The purpose of zipalign is to ensure that all uncompressed data starts
with a particular alignment relative to the start of the file.  This
allows those portions to be accessed directly with mmap() even if they
contain binary data with alignment restrictions.

Some data needs to be word-aligned for easy access, others might benefit
from being page-aligned.  The adjustment is made by altering the size of
the "extra" field in the zip Local File Header sections.  Existing data
in the "extra" fields may be altered by this process.

Compressed data isn't very useful until it's uncompressed, so there's no
need to adjust its alignment.

Alterations to the archive, such as renaming or deleting entries, will
potentially disrupt the alignment of the modified entry and all later
entries.  Files added to an "aligned" archive will not be aligned.

By default, zipalign will not overwrite an existing output file.  With the
"-f" flag, an existing file will be overwritten.

You can use the "-c" flag to test whether a zip archive is properly aligned.

The "-p" flag aligns any file with a ".so" extension, and which is stored
uncompressed in the zip archive, to a 4096-byte page boundary.  This
facilitates directly loading shared libraries from inside a zip archive.

Adding the "-z" option will Zopfli-recompress all compressed files within
the zip archive.  Zopfli provides compression roughly 5% better than zlib,
while remaining completely compatible with zlib decoders.

**Metadata**

* homepage URL: https://github.com/osm0sis/zipalign
* source URL: https://github.com/osm0sis/zipalign
* license: i dont know
* platforms: unix, linux and maybe darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215861
