From: "Jethril" <Jethril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standard lib(rary) extension
Date: Mon, 24 Oct 2022 15:13:41 +0000
Message-ID: <197580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197580
X-GitHub-Login: Jethril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wrote a bunch of functions and helpers and would like to know if you (core contributors) are interested in their integration.

### Steps to reproduce
None.

## Technical details
Here is a list of the functions (some should be integrated into Nix directly, in C++ IMHO):

Lists functions:
```
elemIndexFrom > Finds the supplied element in the list and returns its index, searching from the supplied index to the end.
elemIndex > Finds the supplied element in the list and returns its index, searching from the beginning.
elemLastIndexFrom > Same as elemIndexFrom, but starts searching from index to the end of the list.
elemLastIndex > Same as elemIndex, but starts searching from the end of the list.

sublistIndexFrom > Finds the supplied list in another list and returns its starting index, searching from the supplied index to the end.
sublistIndex > Finds the supplied list in another list and returns its starting index, searching from the beginning.
sublistLastIndexFrom > Same as sublistIndexFrom, but starts searching from index to the end of the list.
sublistLastIndex > Same as sublistIndexFrom, but starts searching the end of the list.

mapFilter > Applies a transformation on a list then filters the transformed value and returns the result as a new list.
listMin > Returns the smallest element from the list.
listMax >Returns the greatest element from the list.
```

Strings functions:
```
indexFrom > Returns the index of the supplied substring in a string, searching from the supplied index to the end.
index > Returns the index of the supplied substring in a string, searching from the beginning.
lastIndexFrom > Returns the index of the supplied substring in a string, searching from the supplied index to the beginning.
lastIndex >  Returns the index of the supplied substring in a string, searching from the end.

splitExtension > Returns an attrset containing the file name and the extension of the supplied path.
baseNameExtensionOf > Returns the file name extension for the supplied path.
baseNameWithoutExtensionOf > Returns the file name without the extension for the supplied path.

hexToU8 > Converts the supplied hex string to a byte.
u8ToHex > Converts the supplied byte to an hex string.
isHexU8 > Tests whether the supplied string is an hex string that could represent a single byte.
isIntString > Tests whether the supplied string is an integer.
isFloatString > Tests whether the supplied string is a float.

decodeURLComponent > Decodes an URL component which can contain "+" and percent-encoded values. Supports UTF-8.
parseURL > Returns an attribute set that contains the different URL components: scheme, authority, path, query and fragment.
```

Miscellaneous functions:
```
coleasce > Returns the second parameter if the first parameter is null.
abs > Computes the mathematical absolute value of a number.
pow > Mathematical power of the first parameter by the second.
shl > Left bitshift.
shr > Right bitshift.

# Replace xx by 8, 16, 32, 64 for bytes, 16 byte integers, 32 byte integers and 64 byte integers.
countLeadingUxxOnes > Count the number of leading bits which value is 1.
countLeadingUxxZeroes > Count the number of leading bits which value is 0.
countTrailingUxxOnes > Same as countLeadingUxxOnes, but counts the trailing bits.
countTrailingUxxZeroes > Same as countLeadingUxxZeroes, but counts the trailing bits.
```

I can make a pull request and merge them in the lib once we've discussed about the format, arguments and documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197580
